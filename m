From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.recoll: init
Date: Mon, 05 Apr 2021 13:05:48 +0000
Message-ID: <118574.c813382788@nixpkgs.nixlore.dev>
In-Reply-To: <118574@nixpkgs.nixlore.dev>
References: <118574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118574#issuecomment-813382788
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@karthikiyengar I would recommend you put
```
with import ./. { };

(python3.withPackages (ps: with ps; [ recoll ])).env
```
in your `shell.nix`. It's important that recoll uses the same version of Python as the one the executable called python refers to.
