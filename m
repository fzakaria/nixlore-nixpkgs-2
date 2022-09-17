From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-watch, stdenv: resolve aarch64-darwin objc redefinition errors
Date: Sat, 17 Sep 2022 15:11:00 +0000
Message-ID: <191235.rc973596138@nixpkgs.nixlore.dev>
In-Reply-To: <191235.rc972943718@nixpkgs.nixlore.dev>
References: <191235@nixpkgs.nixlore.dev> <191235.rc972943718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191235#discussion_r973596138
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix
> @@ -1,4 +1,4 @@
> -{ frameworks, libs, libobjc, Libsystem, libnetwork }: with frameworks; with libs;

The am not sure it's the correct thing to do because of the following lookup order:

> The lookup order is as follows:
>
>1. For the quote form of the include directive, the directory of the current file is searched first.
>2. For the quote form of the include directive, the directories specified by -iquote options are searched in left-to-right >order, as they appear on the command line.
>3. Directories specified with -I options are scanned in left-to-right order.
>4. Directories specified with -isystem options are scanned in left-to-right order.
>5. Standard system directories are scanned.
>6. Directories specified with -idirafter options are scanned in left-to-right order.

We add dependency headers using `-isystem`, presumably so that any warnings in dependencies are ignored when compiling the current project. Meanwhile, many a non-nixpkgs build would pick up `lib[std]c++` and `libc` from the standard system directories. We emulate this in nixpkgs by passing `lib[std]c++` and `libc` after other dependencies.

Without knowing any more details, I presume the lookup order was selected intentionally so that we should keep to the current behavior in `cc-wrapper`.
