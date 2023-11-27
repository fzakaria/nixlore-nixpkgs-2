From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anki: 2.1.65 -> 2.1.66 + refactor
Date: Mon, 27 Nov 2023 10:55:06 +0000
Message-ID: <252981.rc1405983769@nixpkgs.nixlore.dev>
In-Reply-To: <252981.rc1405741770@nixpkgs.nixlore.dev>
References: <252981@nixpkgs.nixlore.dev> <252981.rc1405741770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252981#discussion_r1405983769
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -118,35 +119,37 @@ let
> [...]
>  in
>  python3.pkgs.buildPythonApplication {
> -  inherit pname version src;
> +  inherit pname version;
> +
> +  outputs = [ "doc" "man" "out" ];
>  
> -  outputs = [ "out" "doc" "man" ];

Somewhat obsessed with sorting homogeneous items alphabetically. But you're right, I was made aware of [the guideline](https://nixos.org/manual/nixpkgs/unstable/#multiple-output-file-binaries-first-convention) elsewhere, but forgot that this change made it through. I've changed the order in the [currently open pull request](https://github.com/NixOS/nixpkgs/pull/264796).
