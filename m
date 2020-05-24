From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python37.withPackages has broken venv module
Date: Sun, 24 May 2020 07:04:41 +0000
Message-ID: <88711.c633189801@nixpkgs.nixlore.dev>
In-Reply-To: <88711@nixpkgs.nixlore.dev>
References: <88711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88711#issuecomment-633189801
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One can observe what `virtualenv` thinks and how it decides by running
```
virtualenv python3.6 -vv --clear .virtualenv >&1 2>&1 | grep 'get interpreter info'
```
and then executing one of the resulting output lines like
```
# this is a valid base, as virtualenv detects
/nix/store/ihr1vd2n26y5kgilv5cp924fi5jp77ya-python3-3.6.10/bin/python3.6 /nix/store/yg66p78h4xdi8wmgpkm5rhq56p65sn1d-python3-3.7.7-env/lib/python3.7/site-packages/virtualenv/discovery/py_info.py

# this is an invalid base, as virtualenv detects
/nix/store/km8gd09ghl4i2ryjph1dh3r01xz78q4q-python3-3.6.10-env/bin/python3 /nix/store/yg66p78h4xdi8wmgpkm5rhq56p65sn1d-python3-3.7.7-env/lib/python3.7/site-packages/virtualenv/discovery/py_info.py
```
