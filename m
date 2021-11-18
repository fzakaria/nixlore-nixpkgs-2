From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-watcom-v2: init at unstable 2021-11-30
Date: Thu, 18 Nov 2021 09:39:41 +0000
Message-ID: <124000.rc752062756@nixpkgs.nixlore.dev>
In-Reply-To: <124000.rc748927134@nixpkgs.nixlore.dev>
References: <124000@nixpkgs.nixlore.dev> <124000.rc748927134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124000#discussion_r752062756
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/open-watcom/default.nix b/pkgs/development/compilers/open-watcom/default.nix
> @@ -0,0 +1,147 @@
> +{ stdenv
> +, lib
> +, fetchFromGitHub
> +
> +, withDocs ? false
> +, dosbox
> +, ghostscript
> +, withGUI ? false

| Build | Closure size | Builds time | File differences |
| ------- | ---------------- | --------------- | ------------------- |
| Neither | 556.7MB | 28min | Most tools for all platforms |
| withGui | 573.8MB | 32min | Some additional GUI applications (only on DOS, Windows & OS/2) |
| withDocs | 589.9MB | 84min | PDF documentation of the tools, APIs and introductions to C/C++ |
| Both | 642.7MB | 170min(!) | The above two differences + additional help files for GUI applications |

Due to the highly increased build times and the additional GUI tools not being super necessary, I will keep both of these options disabled by default.

The docs can also be found online, I'll add some links.
