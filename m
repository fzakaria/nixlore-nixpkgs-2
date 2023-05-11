From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pipInstallHook: avoid producing wrong direct_url.json file
Date: Thu, 11 May 2023 17:33:35 +0000
Message-ID: <229472.c1544410416@nixpkgs.nixlore.dev>
In-Reply-To: <229472@nixpkgs.nixlore.dev>
References: <229472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229472#issuecomment-1544410416
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims that bff6c67911ed74cf560bd2b00fb1da32bd2fed63 `python.pipInstallHook: avoid producing wrong direct_url.json file` broke `python310Packages.lz4` in `staging` as:

```
$ nix build --no-link -f. -L python310Packages.lz4
...
python3.10-python-lz4> installing
python3.10-python-lz4> Executing pipInstallPhase
python3.10-python-lz4> Looking in links: dist
python3.10-python-lz4> ERROR: Could not find a version that satisfies the requirement python-lz4 (from versions: none)
python3.10-python-lz4> ERROR: No matching distribution found for python-lz4
python3.10-python-lz4>
```
