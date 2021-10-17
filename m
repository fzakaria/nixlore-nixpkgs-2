From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add musl patches
Date: Sun, 17 Oct 2021 19:50:13 +0000
Message-ID: <141980.rc730467083@nixpkgs.nixlore.dev>
In-Reply-To: <141980.patch.7d89b9435a16@nixpkgs.nixlore.dev>
References: <141980@nixpkgs.nixlore.dev> <141980.patch.7d89b9435a16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141980#discussion_r730467083
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -178,7 +179,39 @@ stdenv.mkDerivation {
>      # fix for the same. Upstream now has a test for this scenario.
>      # https://github.com/systemd/systemd/issues/20514
>      ./0023-path-util-make-find_executable-work-without-proc-mounted.patch
> -  ];
> +  ] ++ lib.optional stdenv.hostPlatform.isMusl (let
> +    oe-core = fetchzip {
> +      url = "https://git.openembedded.org/openembedded-core/snapshot/openembedded-core-14c6e5a4b72d0e4665279158a0740dd1dc21f72f.tar.bz2";
> +      sha256 = "1jixya4czkr5p5rdcw3d6ips8zzr82dvnanvzvgjh67730scflba";

<blockquote><pre>
hash mismatch in fixed-output derivation '/nix/store/14h208f4ggkiyxxhib2im0nkqlfzlhf8-source':
  wanted: sha256:1jixya4czkr5p5rdcw3d6ips8zzr82dvnanvzvgjh67730scflba
  got:    sha256:1jixya4czkr5p5rdcw3d6ips8zzr82dvnanvzvgjh67730scflya
</pre></blockquote>
