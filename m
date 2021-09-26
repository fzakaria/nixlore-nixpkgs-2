From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signald: 0.13.1 -> 0.14.1 and add service
Date: Sun, 26 Sep 2021 13:38:27 +0000
Message-ID: <139472.c927308278@nixpkgs.nixlore.dev>
In-Reply-To: <139472@nixpkgs.nixlore.dev>
References: <139472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139472#issuecomment-927308278
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point about sending and receiving files. I added a group and user parameter, which allows running the signald service under the same user as e.g. mautrix-signald. Also removed the fetchgit leftover noticed by the bot.
I tested sending files from signal to matrix and changing room avatars from matrix to signal and that works now.

I’m using signald in combination with the matrix appservices in #114419. The relevant parts of the config are
```nix
  services.matrix-appservices = {
    addRegistrationFiles = true;
    services = {
      signal = {
        format = "mautrix-python";
        package = pkgs.mautrix-signal;
        serviceDependencies = [ "signald.service" ];
        serviceConfig = {
          ReadWritePaths = [ "/var/lib/signald" ];
        };
        settings = {
          homeserver = …;
          appservice = …;
          bridge = …;

          signal = {
            socket_path = "/run/signald/signald.sock";
            outgoing_attachment_dir = "/var/lib/signald/tmp";
          };
        };
      };
    };
  };

  services.signald = {
    enable = true;
    user = "matrix-as-signal";
    group = "matrix-as-signal";
  };
```

It would be nice to have this somewhere in a service, maybe `services.mautrix-signal` once #114419 is merged?
