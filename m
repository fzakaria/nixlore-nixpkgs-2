From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: use a temporary file for reponse file
Date: Tue, 25 Jul 2023 03:36:41 +0000
Message-ID: <245282.c1649019223@nixpkgs.nixlore.dev>
In-Reply-To: <245282@nixpkgs.nixlore.dev>
References: <245282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245282#issuecomment-1649019223
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TIL what a "response file" is.  Thanks!  [For the benefit of others](https://github.com/NixOS/nixpkgs/pull/245297).

> The fix is to create a temporary file instead and remove it in a trap.

Do we need to remove it?

Debugging failed sandboxed builds in Nix is notoriously difficult.  Really the only reliable tool is `--keep-failed`, and we'd like to leave behind as much useful data as possible for diagnosis (since there's really no reliable way to get a shell inside the sandbox at the point of failure -- I've tried a lot of tools that claim to offer this and none of them really works robustly).

LGTM other than this, but somebody with Darwin hardware should review this.
