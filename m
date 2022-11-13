From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/security/wrappers: simplifications and a fix for #98863
Date: Sun, 13 Nov 2022 21:57:52 +0000
Message-ID: <199599.c1312832223@nixpkgs.nixlore.dev>
In-Reply-To: <199599@nixpkgs.nixlore.dev>
References: <199599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199599#issuecomment-1312832223
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this solution is nicer with respect to usernamespaces.

Note that this doesn't fix anything in no_new_privs environments by itself, but I do intend this to be a first step of fixing that (next ones would be: doing the same to capabilities or reading capabilities from `/proc/self/exe` directly and removing most of the assertions about self and self's location, given that it's obvious that nothing relies on them then).

I would prefer not to try applying `sed` to ELF files: I would be worried that something I can't predict right now will change in the compiler's/linker's behaviour that will break it in a possibly-subtle way (I can't think of any concrete realistic scenario though, as long as the placeholder is unique enough). My two alternatives to rebuilding and to sed would be:
 - creative use of `objcopy` to place a constant in the binary (but that requires binutils, so might not be better at all),
 - placing the name of the target file in an xattr (which can be looked up by doing `getfattr(/proc/self/exe)`, which is guaranteed to point at the binary that's being executed).
