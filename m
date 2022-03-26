From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cppy: 1.1.0 -> 1.2.0
Date: Sat, 26 Mar 2022 13:06:25 +0000
Message-ID: <164469.c1079690708@nixpkgs.nixlore.dev>
In-Reply-To: <164469@nixpkgs.nixlore.dev>
References: <164469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164469#issuecomment-1079690708
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says e9d2785e6b2bccfeb5b23d1eb3c474d0877861ec `cppy: 1.1.0 -> 1.2.0` broke `python3Packages.kiwisolver` build in `staging`

```
$ nix build -f. python3Packages.kiwisolver -L
...
python3.9-kiwisolver> ERROR: Could not find a version that satisfies the requirement cppy>=1.1.0 (from versions: none)
python3.9-kiwisolver> ERROR: No matching distribution found for cppy>=1.1.0
```
