From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add phpExtensions{ssh2,msgpack}
Date: Mon, 13 Mar 2023 16:30:56 +0000
Message-ID: <220814.rc1134269480@nixpkgs.nixlore.dev>
In-Reply-To: <220814.rc1133480974@nixpkgs.nixlore.dev>
References: <220814@nixpkgs.nixlore.dev> <220814.rc1133480974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220814#discussion_r1134269480
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/ssh2/default.nix b/pkgs/development/php-packages/ssh2/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +
> +buildPecl rec {
> +  version = "1.3.1";
> +  pname = "ssh2";
> +
> +  sha256 = "sha256-kJOh+NJNxlg2AnsOI5xQ3o1err+DlrwzMf3TjF1pr9k=";
> +
> +  buildInputs = [ libssh2 ];

It probably only works with `nativeBuildInputs` because we have not enabled `strictDeps` yet.

Nixpkgs manual recently received a [simpler explanation of this topic](https://nixos.org/manual/nixpkgs/unstable/#ssec-stdenv-dependencies-overview) so I recommend to peruse it.
