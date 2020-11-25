From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add override qemu_full
Date: Wed, 25 Nov 2020 20:42:04 +0000
Message-ID: <94370.rc530632907@nixpkgs.nixlore.dev>
In-Reply-To: <94370.r538833741@nixpkgs.nixlore.dev>
References: <94370@nixpkgs.nixlore.dev> <94370.r538833741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94370#discussion_r530632907
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -19,7 +19,7 @@
>  , cephSupport ? false, ceph
>  , openGLSupport ? sdlSupport, mesa, epoxy, libdrm
>  , virglSupport ? openGLSupport, virglrenderer
> -, smbdSupport ? false, samba
> +, smbdSupport ? true, samba

This should not be unconditional as it pull in samba as a dependency. Set it to `!nixosTestRunner` instead if you must.

Instead of doing this I'd rather have a `qemu_full` package that enables all the optional features. Things like `cephSupport` are probably more or just as likely to be used as samba.
