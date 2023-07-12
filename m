From: "gotlougit" <gotlougit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrap mold inside script so dynamic linking works
Date: Wed, 12 Jul 2023 15:54:52 +0000
Message-ID: <242816.c1632798109@nixpkgs.nixlore.dev>
In-Reply-To: <242816@nixpkgs.nixlore.dev>
References: <242816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242816#issuecomment-1632798109
X-GitHub-Login: gotlougit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some discussion on Matrix (thanks @K900 !), I was able to get mold working in a dev shell by using the following snippet:
```nix
let
  mkShell = pkgs.mkShell.override { stdenv = pkgs.stdenvAdapters.useMoldLinker pkgs.stdenv; };
in mkShell { ... }
```

Is there any way we can just expose this as a wrapped mold in Nixpkgs so we don't have to add this to every shell we need mold in?
