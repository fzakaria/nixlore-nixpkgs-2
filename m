From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: provide a deterministically built gcc
Date: Mon, 26 Apr 2021 10:43:10 +0000
Message-ID: <112928.c826728132@nixpkgs.nixlore.dev>
In-Reply-To: <112928@nixpkgs.nixlore.dev>
References: <112928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112928#issuecomment-826728132
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for PGO generally, I believe the main benefit is in better estimates of which code-paths are hot and which are cold.  That should be mostly independent of the machine and more sensitive of the "training inputs".  The rule of thumb is to optimize hot paths for speed and cold paths for code size (which can also improve speed due to saving CPU instruction caches).

EDIT: I forgot to add that PGO and LTO have a good synergy, i.e. using both at once can improve more than sum of using either.
