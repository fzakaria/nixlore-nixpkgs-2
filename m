From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python39Packages.pytest-xdist is non-deterministic
Date: Fri, 24 Sep 2021 09:13:23 +0000
Message-ID: <139292.c926474099@nixpkgs.nixlore.dev>
In-Reply-To: <139292@nixpkgs.nixlore.dev>
References: <139292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139292#issuecomment-926474099
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be an effect of `pytest-xdist-2.3.0/setup.py: use_scm_version={"write_to": "src/xdist/_version.py"},`? I see other python packages in `nixpkgs` sed it out:

```
pkgs/development/python-modules/FormEncode/default.nix:    sed -i 's/use_scm_version=.*,/version="${version}",/' setup.py
```
