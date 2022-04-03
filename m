From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtool: fix /usr/bin/file impurity
Date: Sun, 03 Apr 2022 19:22:53 +0000
Message-ID: <166879.c1086932152@nixpkgs.nixlore.dev>
In-Reply-To: <166879@nixpkgs.nixlore.dev>
References: <166879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166879#issuecomment-1086932152
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2\. fix `libtool.m4` in the libtool package (this [is fixed upstream](https://git.savannah.gnu.org/cgit/libtool.git/commit/?h=branch-1-5&id=da2e352735722917bf0786284411262195a6a3f6)  in libtool 2.4.7)

#167071 is a PR to upgrade to libtool 2.4.7.  ~~Unfortunately it causes downstream build failures with `--option sandbox true`.  I have a mass-rebuild running with `--option sandbox false` and it's going very well, so the sandboxing issue is probably the only obstacle.~~ [Fixed](https://github.com/NixOS/nixpkgs/pull/167071/commits/272648878aa64a4531fd42c84faa977b87c73a1e).

If #167071 merges first then the changes to `pkgs/development/tools/misc/libtool/libtool2.nix` in this PR can be dropped.  However the rest of this PR remains necessary regardless of the libtool upgrade.
