From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/pam: add pwquality
Date: Sat, 18 Oct 2025 01:28:24 +0000
Message-ID: <158513.rc2441506532@nixpkgs.nixlore.dev>
In-Reply-To: <158513.patch.5fb4e3ce5b20@nixpkgs.nixlore.dev>
References: <158513@nixpkgs.nixlore.dev> <158513.patch.5fb4e3ce5b20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158513#discussion_r2441506532
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpwquality/package.nix b/pkgs/by-name/li/libpwquality/package.nix
> @@ -30,7 +32,7 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "libpwquality";
>      repo = "libpwquality";
> -    rev = "${pname}-${version}";
> +    tag = "${finalAttrs.pname}-${finalAttrs.version}";

```suggestion
    tag = "libpwquality-${finalAttrs.version}";
```
This is an anti pattern
