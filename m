From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix cross compilation for armv7l
Date: Wed, 26 Jun 2024 09:54:19 +0000
Message-ID: <220204.c2191286940@nixpkgs.nixlore.dev>
In-Reply-To: <220204@nixpkgs.nixlore.dev>
References: <220204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220204#issuecomment-2191286940
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, I’ve just noticed how buildroot handles that, would it make sense to use `stdenv.hostPlatform.emulator` here? Is that even possible?
> 
> https://github.com/buildroot/buildroot/blob/ecf060a2ff93626fb5fbe1c52b8d42b6ee0fbb5b/package/nodejs/nodejs-src/nodejs-src.mk#L175-L204

The primary idea there is that you no longer technically cross-compile from the point of the node's build system. Thus, all tools node builds for itself are built for the host platform and could be wrapped with a patch to run with qemu. I am not sure how to transfer that directly to the nixpkgs because I would probably need to switch build from cross-compilation, but that would use all tools from the host platform. It gets really complex and hacky. Although it might be required in the end considering that node closed the issue about support for cross compilation on different bitness and the need to also build it on not only x86 (amd64) architecture.
