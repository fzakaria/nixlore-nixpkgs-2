From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Mon, 05 Jun 2023 07:38:33 +0000
Message-ID: <224366.rc1217653903@nixpkgs.nixlore.dev>
In-Reply-To: <224366.rc1217579862@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev> <224366.rc1217579862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366#discussion_r1217653903
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ankisyncd/default.nix b/pkgs/servers/ankisyncd/default.nix
> @@ -1,68 +1,58 @@
> [...]
> -, fetchFromGitHub
> -, python3
> -}:
> +{ lib, stdenvNoCC, fetchFromGitHub, rustPlatform, protobuf }:
>  
> -python3.pkgs.buildPythonApplication rec {
> +let
>    pname = "ankisyncd";

the original name for either the old python version and new rust ones are anki-sync-server and anki-sync-server-rs which aren't the same, and both provide the 'ankisyncd' binary, so I'm not sure honestly...

Could you remind me what pname is used for? nix shell and similar will use whatever is defined in all-package's toplevel, so pname is for listing ouputs?
