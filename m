From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There isn't a clear canonical way to refer to a specific package version.
Date: Tue, 21 Jul 2020 17:05:31 +0000
Message-ID: <93327.c661986395@nixpkgs.nixlore.dev>
In-Reply-To: <93327@nixpkgs.nixlore.dev>
References: <93327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93327#issuecomment-661986395
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I'll try to keep explaining :thinking:

Command that lists versions... has always been there:
```
$ nix-env -qa llvm | cat
llvm-10.0.0
llvm-5.0.2
llvm-6.0.1
llvm-7.1.0
llvm-7.1.0
llvm-8.0.1
llvm-9.0.1
```
but in Nix**Pkgs** [we choose](https://nixos.org/nixpkgs/manual/#sec-versioning) to restrict the number of maintained versions (which has been discussed at length in these threads), so there are few packages that have multiple versions and having this many is very rare.  That approach is take by most distros, because QA is best that way.  I understand that this combination can seem confusing.

But even that way the multi-versioning gets utilized a lot, e.g. for rollbacks.  Perhaps it's worth noting that with Nix the "installed versions" bring all transitive dependencies down to libc and they can contain configuration (or whole OS), contrary to typical multi-version management.

So instead we focused this discussion on installing versions from other/"historic" NixPkgs commits, and there's no built-in tool to search in there... well I tried to explain I personally see limited use for that.  I think usually people choose the NixPkgs version they want (say, latest `release-20.03`) and not some particular package version (apart from cases like LLVM) &ndash; or alternatively they already had some package(s) and they keep them "unupdated" while replacing others with different versions.  Also Flakes are now being introduced as another way of "managing versions".
