From: "a-t-richard" <a-t-richard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix secp256k1 broken package
Date: Sat, 23 May 2020 07:28:55 +0000
Message-ID: <88612.c633000981@nixpkgs.nixlore.dev>
In-Reply-To: <88612@nixpkgs.nixlore.dev>
References: <88612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88612#issuecomment-633000981
X-GitHub-Login: a-t-richard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reflection, I think it's more relevant to add something like:
```
substituteInPlace setup.py --replace "int(i)" "int(i) if i.isdigit() else 0"
```
Instead of:
```
substituteInPlace setup.py --replace "[int(i) for i in setuptools_version.split('.')] < [3, 3]" "setuptools_version < '3.3'"
```
