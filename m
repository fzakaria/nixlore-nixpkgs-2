From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lispPackages.magicl: init at v0.9.1
Date: Fri, 19 Nov 2021 08:38:22 +0000
Message-ID: <146527.c973868036@nixpkgs.nixlore.dev>
In-Reply-To: <146527@nixpkgs.nixlore.dev>
References: <146527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146527#issuecomment-973868036
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Talking to myself here...)

I'm not certain whether this is significant but it seems like our Nix packaging is using ASDF's BUNDLE-OP and that for some reason the problematic system that is being recompiled, `magicl-ext/expokit`, is stored in the parent directory compared with the other compiled systems in the Nix store.

```
[luke@snowy:~/git/nixpkgs]$ find /nix/store/difh4w3gk84pagrsn9zh0jdq2w8k951p-lisp-magicl-v0.9.1 -name '*--system.fasl'
/nix/store/difh4w3gk84pagrsn9zh0jdq2w8k951p-lisp-magicl-v0.9.1/lib/common-lisp/magicl/magicl--ext-expokit--system.fasl
/nix/store/difh4w3gk84pagrsn9zh0jdq2w8k951p-lisp-magicl-v0.9.1/lib/common-lisp/magicl/src/magicl--ext-blas--system.fasl
/nix/store/difh4w3gk84pagrsn9zh0jdq2w8k951p-lisp-magicl-v0.9.1/lib/common-lisp/magicl/src/magicl--ext-lapack--system.fasl
/nix/store/difh4w3gk84pagrsn9zh0jdq2w8k951p-lisp-magicl-v0.9.1/lib/common-lisp/magicl/src/extensions/common/magicl--ext--system.fasl
/nix/store/difh4w3gk84pagrsn9zh0jdq2w8k951p-lisp-magicl-v0.9.1/lib/common-lisp/magicl/src/magicl--core--system.fasl
```

Have to check whether this is important e.g. what is the reason and does it impede the compiled system being picked up at load time (and if so whether that is the reason for the recompilation attempt.)
