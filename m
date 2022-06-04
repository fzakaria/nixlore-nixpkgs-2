From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] schleuder: init
Date: Sat, 04 Jun 2022 12:43:20 +0000
Message-ID: <162808.rc889526447@nixpkgs.nixlore.dev>
In-Reply-To: <162808.patch.1dabedae3e41@nixpkgs.nixlore.dev>
References: <162808@nixpkgs.nixlore.dev> <162808.patch.1dabedae3e41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162808#discussion_r889526447
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/schleuder.nix b/nixos/modules/services/mail/schleuder.nix
> @@ -0,0 +1,100 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    users.users.schleuder.isSystemUser = true;
> +    users.users.schleuder.group = "schleuder";
> +    users.groups.schleuder = {};
> +    environment.systemPackages = [
> +      pkgs.schleuder-cli
> +    ];
> +    services.postfix = {

```suggestion
    services.postfix = lib.mkIf (cfg.enablePostfix) {
```

This should really be optional.
