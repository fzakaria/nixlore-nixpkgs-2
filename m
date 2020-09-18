From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlp: init at 2.4.6
Date: Fri, 18 Sep 2020 21:01:36 +0000
Message-ID: <91291.rc491188803@nixpkgs.nixlore.dev>
In-Reply-To: <91291.rc491073777@nixpkgs.nixlore.dev>
References: <91291@nixpkgs.nixlore.dev> <91291.rc491073777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91291#discussion_r491188803
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
> @@ -1,4 +1,4 @@
> -{ pkgs, lib }:
> +{ pkgs }:
>  
>  with pkgs;

Sorry, this is the reason why I wrote *”This PR now depends on #98185“* and removed the review request GitHub automatically dispatched. It is part of mentioned PR and I will rebase this PR once the dependency (now #98197) is merged. The actual relevant commit in this PR is 9ebbc1dc7907a1193c0fb9097e1a0c93cc16da82.

What has it todo with openlp? OpenLP uses pyqt_with_qtwebkit and the bug fixed in #98197 results in qt version 5.15 being used, for which qtwebkit is marked as broken. Therefore, `openlpFull` cannot build until this is resolved.
