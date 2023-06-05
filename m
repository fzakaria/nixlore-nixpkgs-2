From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Mon, 05 Jun 2023 22:06:51 +0000
Message-ID: <224366.rc1218644289@nixpkgs.nixlore.dev>
In-Reply-To: <224366.rc1218020191@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev> <224366.rc1218020191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366#discussion_r1218644289
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ankisyncd/default.nix b/pkgs/servers/ankisyncd/default.nix
> @@ -1,68 +1,52 @@
> -{ lib
> -, fetchFromGitHub
> -, python3
> -}:
> +{ lib, runCommand, fetchFromGitHub, rustPlatform, protobuf }:

Hmm, I'm just really not convinced people would look for anki-sync-server at all -- that's the github repo name alright, but I've always seen it written ankisyncd everywhere else, and I think it is easier to find if package/service directory names match.

I didn't realize pname/directory name should match so I've just reverted pname back to "ankiysncd", and I'd rather just keep it like this for now: the old package's repo was also anki-sync-server packaged as ankisyncd, this just replaces the outdated python implem with the more up to date rust one.

Sorry for the extra round-trips!
