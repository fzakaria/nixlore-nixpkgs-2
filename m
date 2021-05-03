From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.frozendict: 1.2 -> 2.0.3
Date: Mon, 03 May 2021 15:14:47 +0000
Message-ID: <120737.r650447339@nixpkgs.nixlore.dev>
In-Reply-To: <120737@nixpkgs.nixlore.dev>
References: <120737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120737#pullrequestreview-650447339
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like a regression in octoprint
```
builder for '/nix/store/9vq7lg6hbzf1yfqrawkblj165vz19h8i-python3.8-OctoPrint-1.5.3.drv' failed with exit code 1; last 10 log lines:
  Processing ./OctoPrint-1.5.3-py2.py3-none-any.whl
  Requirement already satisfied: flask<2,>=1.1.2 in /nix/store/ja8r5ljml5p35fry27v0s1bfba3jwjx1-python3.8-Flask-1.1.2/lib/python3.8/site-packages (from OctoPrint==1.5.3) (1.1.2)
  Requirement already satisfied: Click<8,>=7.1.2 in /nix/store/diazka9p575lw1vxy3x39xcjqpq74gp2-python3.8-click-7.1.2/lib/python3.8/site-packages (from OctoPrint==1.5.3) (7.1.2)
  Requirement already satisfied: wrapt<2,>=1.12.1 in /nix/store/jl3wi9rbz8j3m836rmm6wincbkcg25li-python3.8-wrapt-1.12.1/lib/python3.8/site-packages (from OctoPrint==1.5.3) (1.12.1)
  Requirement already satisfied: watchdog in /nix/store/kc69fqm4dqy1jpgivhavqgf03shgr0dh-python3.8-watchdog-2.0.3/lib/python3.8/site-packages (from OctoPrint==1.5.3) (2.0.3)
  Requirement already satisfied: Flask-Login<0.6,>=0.5 in /nix/store/45aggls5294x89mm8qdb2pb442sxjy6d-python3.8-Flask-Login-0.5.0/lib/python3.8/site-packages (from OctoPrint==1.5.3) (0.5.0)
  Requirement already satisfied: pylru<2,>=1.2 in /nix/store/fq8r2n05jzqxq5xz9rbr62bz8li303ac-python3.8-pylru-1.2.0/lib/python3.8/site-packages (from OctoPrint==1.5.3) (1.2.0)
  Requirement already satisfied: pkginfo<2,>=1.5.0.1 in /nix/store/j8nbgpyxza0x0py7mcmw5wkvjjq3yqiq-python3.8-pkginfo-1.7.0/lib/python3.8/site-packages (from OctoPrint==1.5.3) (1.7.0)
  ERROR: Could not find a version that satisfies the requirement frozendict<2,>=1.2 (from octoprint)
  ERROR: No matching distribution found for frozendict<2,>=1.2
  ```
looks like their recent release (1.6.0) added frozendict to to be a python2 only dependency. cc @abbradar  @gebner  @WhittlesJr
