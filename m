From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esbuild: 0.11.15 -> 0.11.19
Date: Wed, 28 Apr 2021 12:36:53 +0000
Message-ID: <121016.c828419633@nixpkgs.nixlore.dev>
In-Reply-To: <121016@nixpkgs.nixlore.dev>
References: <121016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121016#issuecomment-828419633
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can replace your custom update.sh by doing
```nix
{ buildGoModule, fetchFromGitHub, lib, nix-update-script }:
```
and
```nix
  passthru.updateScript = nix-update-script {
    attrPath = pname;
  };
```
in the derivation instead.
