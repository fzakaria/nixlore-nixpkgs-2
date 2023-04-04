From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Tue, 04 Apr 2023 22:10:10 +0000
Message-ID: <224366.rc1157817413@nixpkgs.nixlore.dev>
In-Reply-To: <224366.rc1157264983@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev> <224366.rc1157264983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366#discussion_r1157817413
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ankisyncd/default.nix b/pkgs/servers/ankisyncd/default.nix
> @@ -1,67 +1,59 @@
> -{ lib
> -, fetchFromGitHub
> -, python3
> -, anki
> -}:
> +{ lib, stdenvNoCC, fetchFromGitHub, rustPlatform
> +, protobuf }:

I somewhat like to separate "core" dependencies to build inputs, but it doesn't really matter I guess. It's indeed short enough to fit in a line, changed.
