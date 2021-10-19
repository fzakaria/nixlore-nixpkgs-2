From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] linuxPackages_5_10_hardened: fix patching conflict with patchShebang
Date: Tue, 19 Oct 2021 08:21:05 +0000
Message-ID: <141681.c946475629@nixpkgs.nixlore.dev>
In-Reply-To: <141681@nixpkgs.nixlore.dev>
References: <141681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141681#issuecomment-946475629
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those rebuilds are purely kernel-dependent packages. They will all happen when the kernels are bumped too (see https://github.com/NixOS/nixpkgs/pull/142000, same amount of rebuilds). Merging the patch at the same time as a kernels bump will only cause as many rebuilds as merging just the kernel bump.

Since kernels are updated every week and quite often need changes like these, perhaps a kernel-specific staging branch that gets merged with (or is part of) the weekly bump would be a good idea.
