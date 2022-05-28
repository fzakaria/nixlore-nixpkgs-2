From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Test errors when building git from source on armv7l-linux
Date: Sat, 28 May 2022 15:29:32 +0000
Message-ID: <174934.c1140283825@nixpkgs.nixlore.dev>
In-Reply-To: <174934@nixpkgs.nixlore.dev>
References: <174934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174934#issuecomment-1140283825
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if it would make sense to only enable the tests on x86_64 and aarch64. Our main CI only runs on those platforms so we don't notice test failures on other platforms, we already had tests failing on aarch64, and usually we can just ignore such test failures as they don't seem to affect users. So IMO it would likely be best to simply disable all tests on other platforms to avoid such issues. However, I'm not sure how often this causes such problems. In this case it could also be related to the disabled build sandbox (or maybe https://nixos.org/manual/nix/stable/command-ref/conf-file.html#conf-filter-syscalls but according to the documentation it should default to `true`).
