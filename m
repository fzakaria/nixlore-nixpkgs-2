From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] crystal: 1.2 -> 1.7
Date: Mon, 21 Nov 2022 12:20:05 +0000
Message-ID: <195606.c1321977055@nixpkgs.nixlore.dev>
In-Reply-To: <195606@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606#issuecomment-1321977055
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the current ofborg fussing:
```
error: attribute 'aarch64-linux' missing
       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-0/pkgs/development/compilers/crystal/default.nix:61:18:
           61|         sha256 = sha256s.${stdenv.system};
       … while evaluating the attribute 'buildCommand' of the derivation 'crystal-binary-1.5.0'
       … while evaluating the attribute 'nativeBuildInputs' of the derivation 'crystal-1.6.2'
       … while evaluating the attribute 'buildInputs' of the derivation 'kakoune.cr-unstable-2021-11-12'
```

Kakoune-cr is platforms.unix and uses crystal. Crystal 1.6.2 doesn't do aarch64-linux. Can't test here but it looks like another `crystal = crystal_1_2` for kakoune-cr should resolve this one.
