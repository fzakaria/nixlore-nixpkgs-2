From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Universal module for matrix appservices/bridges
Date: Tue, 06 Sep 2022 03:01:40 +0000
Message-ID: <114419.c1237605888@nixpkgs.nixlore.dev>
In-Reply-To: <114419@nixpkgs.nixlore.dev>
References: <114419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114419#issuecomment-1237605888
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some trial and error, I finally managed to set up `signal-mautrix` as a NixOS service using https://gitlab.com/coffeetables/nix-matrix-appservices

My config:

```nix
let
  nix-matrix-appservices = fetchTarball "https://gitlab.com/coffeetables/nix-matrix-appservices/-/archive/main/main.tar.gz";

  mautrix-signal-module = { config, lib, ... }: {
    imports = [
      (import "${nix-matrix-appservices}/modules" {}).matrix-appservices
    ];

    config = {
      # Mautrix-signal settings
      services.signald.enable = true;
      systemd.services.matrix-as-signal.requires = [ "signald.service" ];
      systemd.services.matrix-as-signal.after = [ "signald.service" ];
      systemd.services.matrix-as-signal.unitConfig = {
        JoinsNamespaceOf = "signald.service";
      };

      services.matrix-appservices = {
        addRegistrationFiles = true;
        homeserverDomain = "nh2.me";
        homeserverURL = "https://nh2.me:8448";
        services = {

          signal = {
            port = 29184;
            format = "mautrix-python";
            package = pkgs.mautrix-signal;
            serviceConfig = {
              StateDirectory = [ "matrix-as-signal" "signald" ];
              SupplementaryGroups = [ "signald" ];
              TimeoutStopSec = 1; # work around the service ignoring SIGTERM, see https://gitlab.com/coffeetables/nix-matrix-appservices/-/issues/12
            };
            settings.signal = {
              socket_path = config.services.signald.socketPath;
              outgoing_attachment_dir = "/var/lib/signald/tmp";
            };
          };

        };
      };
    };

  };
in
{
    imports = [
      mautrix-signal-module
    ];

    # rest of my server config
}
```

I created some issues and PRs at the repo:

* https://gitlab.com/coffeetables/nix-matrix-appservices/-/merge_requests/10
* https://gitlab.com/coffeetables/nix-matrix-appservices/-/issues/11
* https://gitlab.com/coffeetables/nix-matrix-appservices/-/merge_requests/11
* https://gitlab.com/coffeetables/nix-matrix-appservices/-/issues/12

---

However, linking fails for me with this error:

```
mausignald.errors.InternalError: org.sqlite.SQLiteException: org.sqlite.SQLiteException: [SQLITE_READONLY_DBMOVED]  The database file has been moved since it was opened (attempt to write a readonly database)
```

So I filed:

* https://gitlab.com/coffeetables/nix-matrix-appservices/-/issues/13 with [workaround](https://gitlab.com/coffeetables/nix-matrix-appservices/-/issues/13#note_1088734277)
  * the workaround allows me to add the bridge as a linked device successfully in Signal
