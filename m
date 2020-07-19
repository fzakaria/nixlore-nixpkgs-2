From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] exim: add DMARC support
Date: Sun, 19 Jul 2020 08:37:41 +0000
Message-ID: <93357.rc456879847@nixpkgs.nixlore.dev>
In-Reply-To: <93357.r451110883@nixpkgs.nixlore.dev>
References: <93357@nixpkgs.nixlore.dev> <93357.r451110883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93357#discussion_r456879847
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libopendmarc/default.nix b/pkgs/development/libraries/libopendmarc/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchFromGitHub, autoreconfHook, libmilter }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "libopendmarc";
> +  version = "1.3.3";
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +  buildInputs = [ libmilter ];

```suggestion
```

Remove. The `--with-milter` flag is necessary, but that makes everything visible to libopendmarc, so it does not have to be added to `nativeBuildInputs` as well.
