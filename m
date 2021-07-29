From: "psibi" <psibi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ouch: init at 0.1.5
Date: Thu, 29 Jul 2021 12:08:05 +0000
Message-ID: <131538.rc679090429@nixpkgs.nixlore.dev>
In-Reply-To: <131538.rc678989721@nixpkgs.nixlore.dev>
References: <131538@nixpkgs.nixlore.dev> <131538.rc678989721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131538#discussion_r679090429
X-GitHub-Login: psibi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/ouch/default.nix b/pkgs/tools/compression/ouch/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "00ah8hgrppa61jhwb74zl5b509q0yp2pp27w9frm814iqx70qn38";
> +  };
> +
> +  cargoPatches = [
> +    # a patch file to add Cargo.lock in the source code
> +    # https://github.com/vrmiguel/ouch/pull/46
> +    ./add-Cargo.lock.patch
> +  ];

@SuperSandro2000 I did try that, but it gives me this error:
```
$ nix-build -E 'with import <nixpkgs> {}; callPackage ./default.nix {}'                                                                                                
error: cannot coerce a set to a string, at /nix/store/mzh83bazd07785nibm8swwhg2cvi58zi-nixos-21.05.1555.6b940846e99/nixos/pkgs/stdenv/generic/make-derivation.nix:201:11
(use '--show-trace' to show detailed location information)
```
Am I doing something wrong ?
