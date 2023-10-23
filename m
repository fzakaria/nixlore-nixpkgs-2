From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: don't use python3Minimal where it is not required
Date: Mon, 23 Oct 2023 00:36:19 +0000
Message-ID: <254773.c1774253601@nixpkgs.nixlore.dev>
In-Reply-To: <254773@nixpkgs.nixlore.dev>
References: <254773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254773#issuecomment-1774253601
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM except `pkgs/os-specific/linux/kernel/manual-config.nix`; could we undo that one?  Anybody building a whole kernel won't mind building (or downloading) pythonMinimal.  And the linux kernel is one of those packages that we ought to support on all sorts of really-obscure platforms (which might not support the kitchen-sink dependencies of full python), since getting the kernel built is one of the first steps to adding a new platform.
