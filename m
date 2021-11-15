From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/sane: cleanup & new option
Date: Mon, 15 Nov 2021 20:28:40 +0000
Message-ID: <137028.c969293009@nixpkgs.nixlore.dev>
In-Reply-To: <137028@nixpkgs.nixlore.dev>
References: <137028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137028#issuecomment-969293009
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all this looks like a large breaking change. Please don't merge before branch off.

HonestIy I'd rather have programs using sane work out of the box. Therefore I'm not sure this PR is a good direction. One possibility to ensure hot reload is to do like graphics driver to have a symlink in /run/opengl-driver. We could
- make a symlink of the sane backends /run/sane
- add /run/sane to the RPATH of libsane.so

Another thing I have thought, but I'm far from sure it works at all, is to do like we do with nscd:
- configure sane backends only within saned (whose env we easily control)
- for user programs, link a version of libsane that only has saned as backend.
When changing the configuration, programs can still use their own version of libsane.so, we only need to restart saned.

What do you think ?
