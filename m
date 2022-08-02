From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] spidermonkey: update to 102 and fix build under macOS
Date: Tue, 02 Aug 2022 14:47:42 +0000
Message-ID: <179822.rc935691129@nixpkgs.nixlore.dev>
In-Reply-To: <179822.rc913254300@nixpkgs.nixlore.dev>
References: <179822@nixpkgs.nixlore.dev> <179822.rc913254300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179822#discussion_r935691129
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
> @@ -51,16 +54,24 @@ stdenv.mkDerivation (finalAttrs: rec {
>    ] ++ lib.optionals (lib.versionOlder version "91") [
>      autoconf213
>      yasm
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    xcbuild
> +    libobjc
> +    libiconv

I think this is the last open thread.

```suggestion
    libobjc
```
libiconv is already in buildInputs. Can we move libobjc, too?
