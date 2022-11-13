From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/firefox: add more options
Date: Sun, 13 Nov 2022 14:36:17 +0000
Message-ID: <201033.rc1020913217@nixpkgs.nixlore.dev>
In-Reply-To: <201033.patch.7370fcf51783@nixpkgs.nixlore.dev>
References: <201033@nixpkgs.nixlore.dev> <201033.patch.7370fcf51783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201033#discussion_r1020913217
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
> @@ -49,42 +51,106 @@ in {
> [...]
>      };
>    };
>  
>    config = mkIf cfg.enable {
> -    environment.systemPackages = [ cfg.package ];
> +    environment.systemPackages = [
> +      (cfg.package.override {
> +        extraPrefs = cfg.autoConfig;

Firefox may support read this from etc. https://bugzilla.mozilla.org/show_bug.cgi?id=1170092 We can also apply the patch.
