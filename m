From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcloud crashes with SIGSEGV on recent nixpkgs unstable
Date: Sun, 21 May 2023 11:35:19 +0000
Message-ID: <226339.c1556156213@nixpkgs.nixlore.dev>
In-Reply-To: <226339@nixpkgs.nixlore.dev>
References: <226339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226339#issuecomment-1556156213
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okie, I think I've found the culprit - [patchelf generates an invalid `libnode.so` file](https://github.com/NixOS/patchelf/issues/482#issuecomment-1556155689), which is probably caused by https://github.com/NixOS/patchelf/issues/482.

Downgrading patchelf doesn't help here though, and that kinda suggests that there exist some another issue in patchelf that has just gotten exacerbated by https://github.com/NixOS/nixpkgs/pull/209870.

No fix just yet, although I'm open to ideas 😅
