From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moodle-dl: init module
Date: Thu, 01 Apr 2021 12:55:58 +0000
Message-ID: <118192.rc605635377@nixpkgs.nixlore.dev>
In-Reply-To: <118192.patch.f063bceb82e1@nixpkgs.nixlore.dev>
References: <118192@nixpkgs.nixlore.dev> <118192.patch.f063bceb82e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118192#discussion_r605635377
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moodle-dl.nix b/nixos/modules/services/networking/moodle-dl.nix
> @@ -0,0 +1,63 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    users.extraUsers.moodle = {
> +      isNormalUser = false;
> +      home = cfg.directory;
> +      createHome = true;

This isn't ideal. See https://github.com/NixOS/nixpkgs/pull/115332#issuecomment-792287827 for an explanation.

You might want to consider modifying your `systemd.services.moodle-dl.serviceConfig` to look like this instead:

```
      serviceConfig = mkMerge [
        {
          Type = "oneshot";
          User = config.users.users.moodle.name;
          WorkingDirectory = cfg.directory;
        }
        (mkIf (cfg.directory == "/var/lib/moodle-dl") { StateDirectory = "moodle"; })
      ];
```
