From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kvmtool: init at 2021-12-14
Date: Sun, 10 Apr 2022 16:39:58 +0000
Message-ID: <167618.r937288171@nixpkgs.nixlore.dev>
In-Reply-To: <167618@nixpkgs.nixlore.dev>
References: <167618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167618#pullrequestreview-937288171
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails to build on aarch64, with:
```
building
build flags: -j4 -l4 SHELL=/nix/store/3fhxwd5iw6yzky55qhjv5z6zs4niikff-bash-5.1-p16/bin/bash prefix=/nix/store/gqq12ds7ff5rb4qbrzigk4izdi8kvpc3-kvmtool-unstable-2022-04-04
Makefile:341: No static libc found. Skipping guest init
Makefile:347: *** No libfdt found. Please install libfdt-dev package.  Stop.
builder for '/nix/store/v8kd1xisxg6k2nqk25arbb8dxv8prjmj-kvmtool-unstable-2022-04-04.drv' failed with exit code 2
```
IMO you can just set platforms to `platforms = [ "x86_64-linux" ];` and if anyone needs it on another architecture, they can figure it out.
