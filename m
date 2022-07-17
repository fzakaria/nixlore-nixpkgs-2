From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] julia: build julia_17-bin on aarch64-darwin
Date: Sun, 17 Jul 2022 07:18:10 +0000
Message-ID: <181772.c1186427463@nixpkgs.nixlore.dev>
In-Reply-To: <181772@nixpkgs.nixlore.dev>
References: <181772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181772#issuecomment-1186427463
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks pretty darn good! So all tests are passing despite upstream support only being Tier 2 for aarch64-darwin?

Minor comments on the patch itself:

1.) Since both aarch64-darwin and x86_64-darwin uses the same fetched tar ball, define it elsewhere so as not to write the same statement twice?

2.) autoPatchelfHook should probably be a negative check for Darwin than a positive check for Linux.

3.) Is the patch disabling HTTPS tests necessary for tests to pass for Linux? If not, condition its inclusion on Darwin.

4.) I think you forgot to add x86_64-darwin to platforms.

5.) We will need a maintainer for macOS, are you up for it?
