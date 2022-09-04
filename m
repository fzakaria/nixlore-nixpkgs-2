From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pomerium: 0.17.1 -> 0.19.0
Date: Sun, 04 Sep 2022 22:13:34 +0000
Message-ID: <187775.rc962376166@nixpkgs.nixlore.dev>
In-Reply-To: <187775.patch.16215285cd14@nixpkgs.nixlore.dev>
References: <187775@nixpkgs.nixlore.dev> <187775.patch.16215285cd14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187775#discussion_r962376166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/envoy/default.nix b/pkgs/servers/http/envoy/default.nix
> @@ -95,6 +92,13 @@ buildBazelPackage rec {
>        find $bazelOut/external -name requirements.bzl | while read requirements; do
>          sed -i '/# Generated from /d' "$requirements"
>        done
> +      find $bazelOut/external -type f -executable | while read execbin; do
> +        file "$execbin" | grep -q ': ELF .*, dynamically linked,' || continue
> +        echo $execbin

```suggestion
```
