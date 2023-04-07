From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.cryptography: 39.0.1 -> 40.0.1
Date: Fri, 07 Apr 2023 06:24:22 +0000
Message-ID: <224890.c1499982189@nixpkgs.nixlore.dev>
In-Reply-To: <224890@nixpkgs.nixlore.dev>
References: <224890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224890#issuecomment-1499982189
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 5a5994d2adb7d55818fcffd8febcf8e83f45fb9e `python310Packages.cryptography: 39.0.1 -> 40.0.1` broke `python3Packages.pyopenssl` build in `staging`:
```
$ nix build --no-link -f. python3Packages.pyopenssl -L
...
python3.10-pyopenssl> installing
python3.10-pyopenssl> Executing pipInstallPhase
python3.10-pyopenssl> /build/pyOpenSSL-23.0.0/dist /build/pyOpenSSL-23.0.0
python3.10-pyopenssl> Processing ./pyOpenSSL-23.0.0-py3-none-any.whl
python3.10-pyopenssl> ERROR: Could not find a version that satisfies the requirement cryptography<40,>=38.0.0 (from pyopenssl) (from versions: none)
python3.10-pyopenssl> ERROR: No matching distribution found for cryptography<40,>=38.0.0
```
