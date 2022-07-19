From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: patchPhase -> postPatch
Date: Tue, 19 Jul 2022 13:29:42 +0000
Message-ID: <182092.c1189056253@nixpkgs.nixlore.dev>
In-Reply-To: <182092@nixpkgs.nixlore.dev>
References: <182092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182092#issuecomment-1189056253
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, I broke something:

```
       at /Users/smancill/.cache/nixpkgs-review/rev-6ad63c1aa2a0514af04bf87f94dd0331bc82b608/nixpkgs/pkgs/development/libraries/hspell/dicts.nix:4:44:

            3| let
            4|   dict = variant: a: stdenv.mkDerivation ({
             |                                            ^
            5|     inherit (hspell) version src patchPhase nativeBuildInputs;

       … while evaluating the attribute 'patchPhase' of the derivation 'aspell-dict-he-1.1'
```


I'll mark it as draft while I fix it.
