From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trinitycore_{335,434,rolling}: init
Date: Fri, 24 Nov 2023 22:02:47 +0000
Message-ID: <247779.c1826107351@nixpkgs.nixlore.dev>
In-Reply-To: <247779@nixpkgs.nixlore.dev>
References: <247779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247779#issuecomment-1826107351
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The updater fails for me like so. Wouldn't it be better to have something we can tie into `passthru.updateScript`?
>
> ```
> these 2 derivations will be built:
>   /nix/store/fffnygd90xk1ymy1xd7iw89gbw8sk5jx-builder.pl.drv
>   /nix/store/piyhq2287g0akcsx8rykp2y0v66ibw0z-python3-3.11.5-env.drv
> these 6 paths will be fetched (0.39 MiB download, 4.36 MiB unpacked):
>   /nix/store/96k42n8q5nqf29cha8v7n9clvfq0synx-die-hook
>   /nix/store/k34sknk2la1n2ipfs17xsrki06w9ghkf-jq-1.7-dev
>   /nix/store/m9hhq38b56mff146p02z1apvh2cm686w-make-binary-wrapper-hook
>   /nix/store/djh9xz3kahl234g7l02fqqxz2qn0p8hq-python3.11-deprecated-1.2.14
>   /nix/store/pyv77knc3bzik0b5dj5a7c3hvrj3xcds-python3.11-pygithub-2.1.1
>   /nix/store/q5nb98m5166anwky71xsfflb1g4rgx1i-python3.11-pyjwt-2.8.0
> copying path '/nix/store/96k42n8q5nqf29cha8v7n9clvfq0synx-die-hook' from 'https://cache.nixos.org'...
> copying path '/nix/store/k34sknk2la1n2ipfs17xsrki06w9ghkf-jq-1.7-dev' from 'https://cache.nixos.org'...
> copying path '/nix/store/djh9xz3kahl234g7l02fqqxz2qn0p8hq-python3.11-deprecated-1.2.14' from 'https://cache.nixos.org'...
> copying path '/nix/store/q5nb98m5166anwky71xsfflb1g4rgx1i-python3.11-pyjwt-2.8.0' from 'https://cache.nixos.org'...
> building '/nix/store/fffnygd90xk1ymy1xd7iw89gbw8sk5jx-builder.pl.drv'...
> copying path '/nix/store/m9hhq38b56mff146p02z1apvh2cm686w-make-binary-wrapper-hook' from 'https://cache.nixos.org'...
> copying path '/nix/store/pyv77knc3bzik0b5dj5a7c3hvrj3xcds-python3.11-pygithub-2.1.1' from 'https://cache.nixos.org'...
> building '/nix/store/piyhq2287g0akcsx8rykp2y0v66ibw0z-python3-3.11.5-env.drv'...
> created 288 symlinks in user environment
> updating 335
> updating to TDB335.23061
> nix-prefetch-url https://api.github.com/repos/TrinityCore/TrinityCore/tarball/TDB335.23061
> path is '/nix/store/l1ndd7fcw3l7f9h5dw90zpzmx86j9rb5-TDB335.23061'
> updating 434
> updating to TDB434.22011
> nix-prefetch-url https://api.github.com/repos/The-Cataclysm-Preservation-Project/TrinityCore/tarball/TDB434.22011
> path is '/nix/store/0wkafa8fym58n4m3zpnzzbfzknxf9v30-TDB434.22011'
> updating rolling
> updating to TDB1017.23101
> nix-prefetch-url https://api.github.com/repos/TrinityCore/TrinityCore/tarball/TDB1017.23101
> error: failed to extract archive (Write failed)
> Traceback (most recent call last):
>   File "/home/hexa/git/nixos/master/pkgs/servers/trinitycore/./update.py", line 102, in <module>
>     main()
>   File "/home/hexa/git/nixos/master/pkgs/servers/trinitycore/./update.py", line 99, in main
>     update_branch(github, branch)
>   File "/home/hexa/git/nixos/master/pkgs/servers/trinitycore/./update.py", line 84, in update_branch
>     tarball_hash = tc_release.tarball_hash
>                    ^^^^^^^^^^^^^^^^^^^^^^^
>   File "/home/hexa/git/nixos/master/pkgs/servers/trinitycore/./update.py", line 28, in tarball_hash
>     return nix_prefetch_url(self.tarball_url)
>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/home/hexa/git/nixos/master/pkgs/servers/trinitycore/./update.py", line 44, in nix_prefetch_url
>     out = check_output(['nix-prefetch-url', '--type', algo, '--unpack', url])
>           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/lib/python3.11/subprocess.py", line 466, in check_output
>     return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/lib/python3.11/subprocess.py", line 571, in run
>     raise CalledProcessError(retcode, process.args,
> subprocess.CalledProcessError: Command '['nix-prefetch-url', '--type', 'sha256', '--unpack', 'https://api.github.com/repos/TrinityCore/TrinityCore/tarball/TDB1017.23101']' returned non-zero exit status 1.
> ```
I cannot reproduce annoyingly… This seems transient?
