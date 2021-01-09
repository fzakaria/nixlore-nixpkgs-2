From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_zen: 5.10.1 -> 5.10.5
Date: Sat, 09 Jan 2021 17:54:08 +0000
Message-ID: <108688.c757342652@nixpkgs.nixlore.dev>
In-Reply-To: <108688@nixpkgs.nixlore.dev>
References: <108688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108688#issuecomment-757342652
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those are proprietary modules and that's why they don't show up in the hydra build failures, it doesn't even attempt to build them.

amdgpu-pro is only compatible with one kernel version, the legacy nvidia drivers are even less compatible than their newest shiny BLOB of crap and the other two I wouldn't expect to be compatible with any reasonably up-to-date kernel. A quick check confirmed that just now.

Broken modules are simple not being marked as such when a new ABI-incompatible kernel version is added to Nixpkgs. We didn't even have the infrastructure to support doing that until very recently and I'm not sure whether that has been forward-ported from 20.09 yet.

Most of these have been broken for as long as the zen kernel has been in Nixpkgs, that's why I didn't even bother investigating these "failures". The zen kernel is also fairly vanilla and, if anything, it'd support *more* modules than the mainline kernel.
