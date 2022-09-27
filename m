From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Tue, 27 Sep 2022 06:39:23 +0000
Message-ID: <189977.c1259051937@nixpkgs.nixlore.dev>
In-Reply-To: <189977@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#issuecomment-1259051937
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introducing Clang in the install broke the Linux build, because it was using that (unwrapped) Clang as a linker. This is now fixed.

At some point, I thought the wrapper was causing this, so I also sat down and dug into the CLI parsing code in Swift. I updated the wrapper to match that logic, and it's now in much better shape.

The branch is rebased on latest staging, and verified again on `x86_64-darwin`, `aarch64-darwin`, and `aarch64-linux`. I'm running an `x86_64-linux` build on nixbuild.net now.
