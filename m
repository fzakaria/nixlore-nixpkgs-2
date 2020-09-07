From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailpile: 1.0.0rc2 -> 1.0.0rc6
Date: Mon, 07 Sep 2020 17:17:55 +0000
Message-ID: <97274.rc484527624@nixpkgs.nixlore.dev>
In-Reply-To: <97274.rc484089344@nixpkgs.nixlore.dev>
References: <97274@nixpkgs.nixlore.dev> <97274.rc484089344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97274#discussion_r484527624
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imgsize/default.nix b/pkgs/development/python-modules/imgsize/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +, fetchPypi
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "imgsize";
> +  version = "2.1";
> +
> +  format = "wheel";

usually testing, as wheel will usually filter out tests, and they are nice to ensure that the package is still valid with the dependencies we give it (which is just the interpreter in this case)

Other reason is that the wheel may contained compiled code, and it's generally prefered to use the toolchain that nixpkgs provides
