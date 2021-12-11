From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyyaml: 5.4.1.1 -> 6.0
Date: Sat, 11 Dec 2021 16:16:17 +0000
Message-ID: <145807.c991698833@nixpkgs.nixlore.dev>
In-Reply-To: <145807@nixpkgs.nixlore.dev>
References: <145807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145807#issuecomment-991698833
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says `python3Packages.pyyaml: 5.4.1.1 -> 6.0` db01e386f4fe725bfd1f733c26e74dc838156233 broke `awscli` in `staging`:
```
$ nix build -f. awscli -L
...
awscli> installing
awscli> Executing pipInstallPhase
awscli> /build/awscli-1.22.14/dist /build/awscli-1.22.14
awscli> Processing ./awscli-1.22.14-py3-none-any.whl
awscli> Requirement already satisfied: colorama<0.4.4,>=0.2.5 in /nix/store/lsby77isz3iaivz4brh4h28rgpydxfg5-python3.9-colorama-0.4.3/lib/python3.9/site-packages (from awscli==1.22.14) (0.4.3)
awscli> Requirement already satisfied: rsa<5,>=3.1.2 in /nix/store/6avnhxkxy1h6h0viw8afpw70bp626rsv-python3.9-rsa-4.8/lib/python3.9/site-packages (from awscli==1.22.14) (4.8)
awscli> Requirement already satisfied: s3transfer<0.6.0,>=0.5.0 in /nix/store/6gqf8v5n55mdd7i3avijccn0xm36qlnl-python3.9-s3transfer-0.5.0/lib/python3.9/site-packages (from awscli==1.22.14) (0.5.0)
awscli> ERROR: Could not find a version that satisfies the requirement PyYAML<5.5,>=3.10 (from awscli) (from versions: none)
awscli> ERROR: No matching distribution found for PyYAML<5.5,>=3.10
```
