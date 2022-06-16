From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm-config is unusable with static libraries and cross compilation
Date: Thu, 16 Jun 2022 23:08:38 +0000
Message-ID: <148117.c1158245576@nixpkgs.nixlore.dev>
In-Reply-To: <148117@nixpkgs.nixlore.dev>
References: <148117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148117#issuecomment-1158245576
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be broken again:

```console
$ llvm-config --link-static --libnames
llvm-config: error: missing: /nix/store/9v0lw5dic6lclv5b2gzvzq2zwqcb1qf8-llvm-14.0.1-lib/lib/libLLVMDemangle.a
llvm-config: error: missing: /nix/store/9v0lw5dic6lclv5b2gzvzq2zwqcb1qf8-llvm-14.0.1-lib/lib/libLLVMSupport.a
...
```

Because static libraries have been moved to the `dev` output (#162607):

```console
$ ls -1 /nix/store/pnbwn67snfkmd5p0sf5rvl9a54wraqs8-llvm-14.0.1-dev/lib/{libLLVMDemangle.a,libLLVMSupport.a}
/nix/store/pnbwn67snfkmd5p0sf5rvl9a54wraqs8-llvm-14.0.1-dev/lib/libLLVMDemangle.a
/nix/store/pnbwn67snfkmd5p0sf5rvl9a54wraqs8-llvm-14.0.1-dev/lib/libLLVMSupport.a
```

I am new to Nix and not very familiar with LLVM, are there any workarounds? like an environment variable or an override to point `llvm-config` to the correct directory?
