From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: init at 1.0.0
Date: Thu, 08 Jun 2023 15:45:17 +0000
Message-ID: <236675.rc1223234119@nixpkgs.nixlore.dev>
In-Reply-To: <236675.rc1223172004@nixpkgs.nixlore.dev>
References: <236675@nixpkgs.nixlore.dev> <236675.rc1223172004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236675#discussion_r1223234119
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
> @@ -0,0 +1,66 @@
> +{ stdenv
> +, meson
> +, ninja
> +, cmake
> +, pkg-config
> +, lit
> +, nixUnstable

> Just curious but which features on `nixUnstable` are required for nixd?

There is no particular need, but there are significant disruptive changes in command line argument parsing and path handling between nix stable and Unstable.

CommandLine parsing: https://github.com/nix-community/nixd/blob/b5079c4d79905048d3c0b39e1a2a6a66067f1111/lib/nixd/include/nixd/EvalDraftStore.h#L90

Path: https://github.com/nix-community/nixd/pull/86/files
