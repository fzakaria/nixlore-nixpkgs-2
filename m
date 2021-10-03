From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: Update runtime dependencies
Date: Sun, 03 Oct 2021 14:42:09 +0000
Message-ID: <140270.c932965417@nixpkgs.nixlore.dev>
In-Reply-To: <140270@nixpkgs.nixlore.dev>
References: <140270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140270#issuecomment-932965417
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would like to have two versions of the toolchain, something like toolchain-minimal and toolchain-full.

Sounds like a good compromise. Thanks!

I also planned to add other target architectures, but now I think I will integrate your update script first before I do any other changes. Else, the package file might get a bit messy. https://github.com/felixsinger/nixpkgs/commits/pkgs/cbtoolchain-add-archs

Which naming scheme do you prefer? I intended to use `coreboot-toolchain.<arch>`. What do you think about `coreboot-toolchain.<variant>.<arch>`? It would look like this `coreboot-toolchain.minimal.i386`.

So the order of changes is as follows:
* Integrate update script (#140383)
* Add configurable extra dependencies (will be this PR here)
* Add other target architectures (todo)
