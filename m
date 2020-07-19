From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] exim: add DMARC support
Date: Sun, 19 Jul 2020 08:43:12 +0000
Message-ID: <93357.rc456880450@nixpkgs.nixlore.dev>
In-Reply-To: <93357.r451110883@nixpkgs.nixlore.dev>
References: <93357@nixpkgs.nixlore.dev> <93357.r451110883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93357#discussion_r456880450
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

This is not just a library, but also contains useful standalone programs. So, it is probably better to call this derivation `opendmarc`. I propose to move it to `pkgs/tools/networking/mail/opendmarc`. Then you could also add

```
  outputs = [ "bin" "dev" "out" ];
```

After the `src` attribute, so that e.g. exim doesn't get the headers or binaries in its closure. Or that if someone installs the binary output that they don't get the headers.
