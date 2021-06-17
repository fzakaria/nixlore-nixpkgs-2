From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmbim: fix cross by disabling introspection
Date: Thu, 17 Jun 2021 21:10:45 +0000
Message-ID: <127265.rc653947477@nixpkgs.nixlore.dev>
In-Reply-To: <127265.rc653946810@nixpkgs.nixlore.dev>
References: <127265@nixpkgs.nixlore.dev> <127265.rc653946810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127265#discussion_r653947477
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libmbim/default.nix b/pkgs/development/libraries/libmbim/default.nix
> @@ -1,11 +1,12 @@
> [...]
>  , fetchurl
>  , pkg-config
> -, gobject-introspection
>  , glib
>  , python3
>  , systemd
>  , libgudev
> +, withIntrosection ? stdenv.hostPlatform == stdenv.buildPlatform

Can also be inlined

```
(lib.enableFeature (stdenv.hostPlatform == stdenv.buildPlatform) "introspection")
