From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.galois: init at 0.0.32
Date: Thu, 11 Aug 2022 08:59:57 +0000
Message-ID: <185879.c1211721705@nixpkgs.nixlore.dev>
In-Reply-To: <185879@nixpkgs.nixlore.dev>
References: <185879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185879#issuecomment-1211721705
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First you see the hook getting executed and then a number of gateways started that are used for tests. 
```
python3.10-galois> pytestXdistHook
python3.10-galois> pytestCheckPhase
python3.10-galois> Executing pytestCheckPhase
python3.10-galois> ============================= test session starts ==============================
python3.10-galois> platform linux -- Python 3.10.5, pytest-7.1.2, pluggy-1.0.0
python3.10-galois> rootdir: /build/source, configfile: setup.cfg, testpaths: tests
python3.10-galois> plugins: xdist-2.5.0, forked-1.4.0
python3.10-galois> gw0 [7323] / gw1 [7323] / gw2 [7323] / gw3 [7323] / gw4 [7323] / gw5 [7323]
[...]
python3.10-galois> ======================= 7323 passed in 461.91s (0:07:41) =======================
```

> As an aside, this doesn't seem to be documented anywhere

Yeah, oops. Should be part of `docs/language-frameworks/python.section.md`, but it's missing.
