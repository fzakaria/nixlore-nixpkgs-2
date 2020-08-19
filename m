From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.tensorflow_2: 2.1.0 -> 2.3.0
Date: Wed, 19 Aug 2020 22:36:03 +0000
Message-ID: <94323.c676782743@nixpkgs.nixlore.dev>
In-Reply-To: <94323@nixpkgs.nixlore.dev>
References: <94323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94323#issuecomment-676782743
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does adding 
```
bazel-build = buildBazelPackage {
    ...
    removeRulesCC = false;
    ...
}
```
fix the issue?

I did a bit of work trying to get this compiling with a ROCm backend [here](https://github.com/Wulfsta/nixos-rocm/blob/3.5.x-tf_source/pkgs/development/libraries/tensorflow/source/2/default.nix), there might be a handful of useful things in that derivation.
