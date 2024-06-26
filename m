From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix cross compilation for armv7l
Date: Wed, 26 Jun 2024 13:20:05 +0000
Message-ID: <220204.c2191682939@nixpkgs.nixlore.dev>
In-Reply-To: <220204@nixpkgs.nixlore.dev>
References: <220204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220204#issuecomment-2191682939
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, at least getting the QEMU wrapper patch seems doable unless I’m missing something here.

Yes, that is the easy part. The nasty part is in providing the host toolchain as a build one without actually using `callPackage` from the host platform (that would pull all dependencies and thus be effectively built in the qemu, which is really slow).
