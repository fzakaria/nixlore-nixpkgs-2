From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sourcehut: fix #198478
Date: Tue, 01 Nov 2022 17:17:13 +0000
Message-ID: <198720.c1298857255@nixpkgs.nixlore.dev>
In-Reply-To: <198720@nixpkgs.nixlore.dev>
References: <198720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198720#issuecomment-1298857255
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siraben, thanks for that report on `aarch64-darwin`. Could you maybe share the logs to help identify the problem?
Just by looking at `hub.nix` I can only see a difference from other packages, `SRHT_PATH` is not set:
```bash
export SRHT_PATH=${srht}/${python.sitePackages}/srht
```
But if it were required, I currently don't see why it would not also fail on `x86_64`.
