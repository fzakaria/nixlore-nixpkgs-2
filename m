From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "Lightweight Music Server" application + service
Date: Wed, 24 Nov 2021 13:22:35 +0000
Message-ID: <147206.rc756068952@nixpkgs.nixlore.dev>
In-Reply-To: <147206.patch.b8b238c1f646@nixpkgs.nixlore.dev>
References: <147206@nixpkgs.nixlore.dev> <147206.patch.b8b238c1f646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147206#discussion_r756068952
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/lms.nix b/nixos/modules/services/misc/lms.nix
> @@ -0,0 +1,234 @@
> [...]
> +    users.users = mkIf (cfg.user == "lms") {
> +      lms = {
> +        isSystemUser = true;
> +        description = "LMS service user";
> +        name = cfg.user;
> +        group = "lms";
> +        home = cfg.home;
> +        createHome = true;

This is usually a bad idea: https://github.com/NixOS/nixpkgs/pull/115332#issuecomment-792287827

How about we use this instead:
```nix
systemd.services.lms.serviceConfig = mkMerge [
  {
    ExecStart = ...
    Restart = ...
    User = ...
  }
  (mkIf (cfg.home == "lms") {
    StateDirectory = "lms";
  })
];
```

Then we can change the description of `services.lms.home` to:

The directory where lms uses as a working directory to store its state. If left as the default value this directory will automatically be created before the lms server starts, otherwise the sysadmin is responsible for ensuring the directory exists with appropriate ownership and permissions.
