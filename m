From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.watchdog: use older version on x86_64-darwin to fix build
Date: Wed, 26 Jan 2022 00:00:19 +0000
Message-ID: <156597.c1021721645@nixpkgs.nixlore.dev>
In-Reply-To: <156597@nixpkgs.nixlore.dev>
References: <156597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156597#issuecomment-1021721645
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WFM macos 10.15. We're going to have a bunch of depending packages now complaining about the version, e.g.

```
builder for '/nix/store/1him75hyhydrnmlwjxh0v5p6vxcb0177-python3.9-mkdocs-1.2.3.drv' failed with exit code 1; last 10 log lines:
  Requirement already satisfied: pyyaml-env-tag>=0.1 in /nix/store/9gh17mjpgp46qkrcqzvwwbjan8qprggp-python3.9-pyyaml-env-tag-0.1/lib/python3.9/site-packages (from mkdocs==1.2.3) (0.1)
  Requirement already satisfied: Jinja2>=2.10.1 in /nix/store/2m453hbm95242b7w0b04xb5hhxkshpi3-python3.9-Jinja2-3.0.3/lib/python3.9/site-packages (from mkdocs==1.2.3) (3.0.3)
  Requirement already satisfied: packaging>=20.5 in /nix/store/rhpwj5hvjb16slfaidm71hsl3cqwpj9v-python3.9-packaging-21.3/lib/python3.9/site-packages (from mkdocs==1.2.3) (21.3)
  Requirement already satisfied: ghp-import>=1.0 in /nix/store/xr685nfi92p2w95dk4q4yijr6ma5wdxd-python3.9-ghp-import-2.0.2/lib/python3.9/site-packages (from mkdocs==1.2.3) (2.0.2)
  Requirement already satisfied: PyYAML>=3.10 in /nix/store/pl0jwsmdba74bnzrsznjzi6lixlapq9b-python3.9-PyYAML-6.0/lib/python3.9/site-packages (from mkdocs==1.2.3) (6.0)
  Requirement already satisfied: Markdown>=3.2.1 in /nix/store/kjiisq3bipw1ikprd4ai4syn8cnylxzp-python3.9-markdown-3.3.6/lib/python3.9/site-packages (from mkdocs==1.2.3) (3.3.6)
  Requirement already satisfied: click>=3.3 in /nix/store/jwdirr37msj0jjcxvgzf61gxxk5ij9i4-python3.9-click-8.0.3/lib/python3.9/site-packages (from mkdocs==1.2.3) (8.0.3)
  Requirement already satisfied: importlib-metadata>=3.10 in /nix/store/ixf9r5yjb7s34j1ms4j216v76lfszr5h-python3.9-importlib-metadata-4.10.0/lib/python3.9/site-packages (from mkdocs==1.2.3) (4.10.0)
  ERROR: Could not find a version that satisfies the requirement watchdog>=2.0 (from mkdocs) (from versions: none)
  ERROR: No matching distribution found for watchdog>=2.0
```

but I guess it's better than nothing (for now)
