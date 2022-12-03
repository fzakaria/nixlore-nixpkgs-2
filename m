From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] clang-tools: move into llvmPackages
Date: Sat, 03 Dec 2022 01:11:40 +0000
Message-ID: <191698.c1335998006@nixpkgs.nixlore.dev>
In-Reply-To: <191698@nixpkgs.nixlore.dev>
References: <191698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191698#issuecomment-1335998006
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just make a new derivation `clang-tools-python` instead. This way, packages depending on `clang-tools` won't have to rebuild whenever python gets rebuild.

Wrapping the Python scripts into a new package also guarantees zero rebuild of the current packages, and is thus easier to backport.
