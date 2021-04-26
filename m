From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: 4.1.1 -> 4.1.2
Date: Mon, 26 Apr 2021 16:56:28 +0000
Message-ID: <120751.rc620479755@nixpkgs.nixlore.dev>
In-Reply-To: <120751.patch.6e8ee0e2d87b@nixpkgs.nixlore.dev>
References: <120751@nixpkgs.nixlore.dev> <120751.patch.6e8ee0e2d87b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120751#discussion_r620479755
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
> @@ -68,7 +68,14 @@ python3.pkgs.buildPythonApplication {
>      attrs
>      bitstring
>      cryptography
> -    dnspython

isn't the dependency relaxation enough to fix the build?
``` patch
--- contrib/requirements/requirements.txt
+++ contrib/requirements/requirements.txt
@@ -10,4 +10,4 @@ attrs>=19.2.0
 
 # Note that we also need the dnspython[DNSSEC] extra which pulls in cryptography,
 # but as that is not pure-python it cannot be listed in this file!
-dnspython>=2.0,<2.1
+dnspython>=2.0
```
