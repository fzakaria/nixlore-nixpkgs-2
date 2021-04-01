From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moodle-dl: init module
Date: Thu, 01 Apr 2021 13:00:48 +0000
Message-ID: <118192.rc605638830@nixpkgs.nixlore.dev>
In-Reply-To: <118192.patch.f063bceb82e1@nixpkgs.nixlore.dev>
References: <118192@nixpkgs.nixlore.dev> <118192.patch.f063bceb82e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118192#discussion_r605638830
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moodle-dl.nix b/nixos/modules/services/networking/moodle-dl.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +    system.activationScripts.moodle-dl-config = "ln -sfn ${toString moodle-dl-json} ${cfg.directory}/config.json";
> +
> +    systemd.services.moodle-dl = {
> +      enable = true;
> +      serviceConfig = {
> +        Type = "oneshot";
> +        User = config.users.extraUsers.moodle.name;

What about `Group`?

[nobody/nogroup shouldn't be used](https://github.com/NixOS/nixpkgs/issues/55370)
