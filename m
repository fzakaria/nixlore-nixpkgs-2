From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Tue, 03 Oct 2023 11:04:56 +0000
Message-ID: <235226.c1744736145@nixpkgs.nixlore.dev>
In-Reply-To: <235226@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#issuecomment-1744736145
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nviets thanks, good catch, I tested with https://github.com/SomeoneSerge/nixpkgs/commit/56e2da21376c85472847e6fcfbe76d45526bea70 and got the same error: it's just `_catboost.so` trying to dlopen libcuda.so. We need to add the respective runpath: https://github.com/SomeoneSerge/nixpkgs/pull/8/commits/a290d7c49c61b51888b2f8802e120a0cacdb1675
