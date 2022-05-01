From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeInitrdNG: Strip more and remove output
Date: Sun, 01 May 2022 13:31:26 +0000
Message-ID: <171134.rc862475820@nixpkgs.nixlore.dev>
In-Reply-To: <171134.patch.e5995b22353d@nixpkgs.nixlore.dev>
References: <171134@nixpkgs.nixlore.dev> <171134.patch.e5995b22353d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171134#discussion_r862475820
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/make-initrd-ng/src/main.rs b/pkgs/build-support/kernel/make-initrd-ng/src/main.rs
> @@ -85,12 +83,25 @@ fn copy_file<P: AsRef<Path> + AsRef<OsStr>, S: AsRef<Path>>(
>              }
>          }
>          if !found {
> -            // glibc makes it tricky to make this an error because
> +            // glibc makes this tricky because
>              // none of the files have a useful rpath.
> -            println!("Warning: Couldn't satisfy dependency {} for {:?}", line, OsStr::new(&source));
> +            if !line.starts_with("libc.so.") && !line.starts_with("ld-linux-") {

I mean it's still not quite right, right? If any glibc lib depends on another other than `libc.so`, then this will break. You can see why I made this a warning to begin with :P
