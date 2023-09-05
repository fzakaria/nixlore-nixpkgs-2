From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {python3.pkgs.pybind11, cdrtools, nix}: disable fortify hardening on musl
Date: Tue, 05 Sep 2023 23:47:48 +0000
Message-ID: <253471.c1707450095@nixpkgs.nixlore.dev>
In-Reply-To: <253471@nixpkgs.nixlore.dev>
References: <253471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253471#issuecomment-1707450095
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Incidentally, this made me look into the case where the `nix` build was failing - looks like it fails when code tries to get a function pointer for `vsnprintf`, which is of course impossible with "always_inline". So there are clearly some cases which will never work properly with fortify-headers' approach.
