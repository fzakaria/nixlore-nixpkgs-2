From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python39Packages.jupyterlab fails to build under channel nixos 22.05
Date: Sat, 16 Jul 2022 19:43:56 +0000
Message-ID: <181748.c1186276023@nixpkgs.nixlore.dev>
In-Reply-To: <181748@nixpkgs.nixlore.dev>
References: <181748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181748#issuecomment-1186276023
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected a bit on master. It appears that b9f50b7803a0d85bea6ef51ab3a75ec43add7a57 broke it (`nix-build -A python3.pkgs.jupyterlab`), but then sometime after that it got fixed (TODO: bisect that). IOW, maybe we can backport the fix.
