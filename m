From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: provide a deterministically built gcc
Date: Wed, 07 Apr 2021 09:29:18 +0000
Message-ID: <112928.c814764164@nixpkgs.nixlore.dev>
In-Reply-To: <112928@nixpkgs.nixlore.dev>
References: <112928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112928#issuecomment-814764164
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[tom@tom:~/nixpkgs]$ nix-store --dump $(nix-build -A gcc10.cc) | md5sum
aa08b5e886bdd673feb9767e5f9bee99  -
```
```
[tom@tom:~/nixpkgs]$ nix build .#legacyPackages.x86_64-linux.gcc10.cc && nix hash path $(nix path-info ./result)
sha256-MgPJsdox3ErU7uSYxnbMbg2MDrSDbs/Li/tjcYc7mXk=
```
Not sure what is best way to do comparison.
