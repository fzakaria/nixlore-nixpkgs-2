From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/13]_ocamlPackages:_irmin_2.2.0_=E2=86=92_2.4.0;_g?= =?utf-8?q?it:_2.13_=E2=86=92_3.2.0;_and_related_changes?=
Date: Sun, 14 Feb 2021 14:50:21 +0000
Message-ID: <110184.rc575819539@nixpkgs.nixlore.dev>
In-Reply-To: <110184.patch.ebdf6ffa90a6@nixpkgs.nixlore.dev>
References: <110184@nixpkgs.nixlore.dev> <110184.patch.ebdf6ffa90a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110184#discussion_r575819539
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/git/unix.nix b/pkgs/development/ocaml-modules/git/unix.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  useDune2 = true;
> +
> +  propagatedBuildInputs = [
> +    mmap rresult result bigstringaf
> +    fmt bos fpath uri digestif logs lwt git-cohttp-unix mirage-clock
> +    mirage-clock-unix astring awa cmdliner cohttp-lwt-unix decompress
> +    domain-name ipaddr mtime tcpip awa-mirage mirage-flow

Some of these libraries need not be propagated: awa awa-mirage cmdliner git-cohttp-unix mirage-clock mirage-clock-unix tcpip.
