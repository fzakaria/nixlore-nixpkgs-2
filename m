From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/check-meta: change to allowlist and blocklist
Date: Tue, 23 Feb 2021 14:43:00 +0000
Message-ID: <114127.rc581093711@nixpkgs.nixlore.dev>
In-Reply-To: <114127.patch.218c27033b3d@nixpkgs.nixlore.dev>
References: <114127@nixpkgs.nixlore.dev> <114127.patch.218c27033b3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114127#discussion_r581093711
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -16,8 +16,8 @@ let
>    allowUnfree = config.allowUnfree or false
>      || builtins.getEnv "NIXPKGS_ALLOW_UNFREE" == "1";
>  
> -  whitelist = config.whitelistedLicenses or [];
> -  blacklist = config.blacklistedLicenses or [];
> +  allowlist = config.allowlistedLicenses or [];
> +  blocklist = config.blocklistedLicenses or [];

What about providing backwards compatibility via:

```suggestion
  allowlist = config.allowlistedLicenses or config.whitelistedLicenses or [];
  blocklist = config.blocklistedLicenses or config.blacklistedLicenses or [];
```
