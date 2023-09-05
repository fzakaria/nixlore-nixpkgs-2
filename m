From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {python3.pkgs.pybind11, cdrtools, nix}: disable fortify hardening on musl
Date: Tue, 05 Sep 2023 22:30:30 +0000
Message-ID: <253471.c1707397066@nixpkgs.nixlore.dev>
In-Reply-To: <253471@nixpkgs.nixlore.dev>
References: <253471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253471#issuecomment-1707397066
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, mkderivation doesn't seem to like `null` in this context, guessing the only way to avoid a rebuild would be to do a `// optionalAttrs isMusl { hardeningDisable = [...]; }` which is super ugly.
