From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildLayeredImage has surprising behaviour wrt. symlink paths on different backends
Date: Wed, 16 Dec 2020 11:40:03 +0000
Message-ID: <107021.c746156242@nixpkgs.nixlore.dev>
In-Reply-To: <107021@nixpkgs.nixlore.dev>
References: <107021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107021#issuecomment-746156242
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

🤣 docker.. sounds like an upstream issue, no? What happens if you do the
equivalent in a Dockerfile?

On Wed, 16 Dec 2020, 12:36 Sarah Brofeldt, <notifications@github.com> wrote:

> *Describe the bug*
> I'm not sure I'd really classify this as a bug, but it is a least
> surprising behaviour on some docker storage backends, so I'd like to
> document this. I'm not sure whether docker really has any formal semantics
> with respect to the loading process.
>
> The TL;DR: Some buildLayeredImages may be usable on some storage backends
> but not on others when symlinked paths are involved.
>
> *To Reproduce*
>
> Consider:
>
> let
>
>   nixpkgs = builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/e9158eca70ae59e73fae23be5d13d3fa0cfc78b4.tar.gz";
>
>   pkgs = import nixpkgs { config = {}; overlays = []; };
>
>
>
>   real = pkgs.writeTextDir "dir/real" "contents";
>
>   symlink = pkgs.runCommandNoCC "symlink" {} ''
>
>     ln -s ${real} $out
>
>   '';
>
> in
>
> pkgs.dockerTools.buildLayeredImage {
>
>   name = "symlink-image";
>
>   contents = [symlink];
>
> }
>
>
> This image fails to load on an ext4/overlayfs setup:
>
> 49ebdedff0c8: Loading layer [==================================================>]  10.24kB/10.24kB
>
> e12f90c968f3: Loading layer [==================================================>]  10.24kB/10.24kB
>
> Error processing tar file(exit status 1): mkdir /nix/store/58f4852rq2517gayjdc8lnvr6chklsgc-symlink/dir: no such file or directory
>
>
> But succeeds on a zfs-backed docker setup:
>
> 49ebdedff0c8: Loading layer [==================================================>]  10.24kB/10.24kB
>
> e12f90c968f3: Loading layer [==================================================>]  10.24kB/10.24kB
>
> 20125547c15a: Loading layer [==================================================>]  10.24kB/10.24kB
>
> Loaded image: symlink-image:yf3llawsrlqky9cnmpv29hkyys368329
>
>
> I imagine this is because of the storage backend's behaviour wrt. earlier
> layers' files.
>
> *Expected behavior*
> Image loads the same on all backends.
>
> *Additional context*
>
> This was discovered because our docker images became unpullable on some
> hosts (overlay) but not others (zfs) after crate2nix started using symlinks
> for tested builds: kolloch/crate2nix#143
> <https://github.com/kolloch/crate2nix/pull/143>
>
> @andir <https://github.com/andir> might find this interesting. 😸
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/107021>, or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAE365FUIMW5ZSFKESUS7E3SVCLURANCNFSM4U523SZQ>
> .
>
