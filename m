From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-repart: init
Date: Fri, 10 Feb 2023 14:52:46 +0000
Message-ID: <214396.c1425916292@nixpkgs.nixlore.dev>
In-Reply-To: <214396@nixpkgs.nixlore.dev>
References: <214396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214396#issuecomment-1425916292
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks nice.  We indeed can't use `/sysroot/etc/repart.d`(unless we move building `/etc` to stage-1 as well; which is a way bigger change)  so this seems like a good workaround.

It's not fully clear to me how `definitionsDirectory` ends up in the stage-2 nix store though.  I don't fully understand the comment that explains how it works.

_edit : Ah because it's included in `environment.etc` _
