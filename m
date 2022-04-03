From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.pytorchWithCuda` build failure on x86_64-linux as of `3058e76a`
Date: Sun, 03 Apr 2022 02:46:09 +0000
Message-ID: <161843.c1086764724@nixpkgs.nixlore.dev>
In-Reply-To: <161843@nixpkgs.nixlore.dev>
References: <161843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161843#issuecomment-1086764724
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in https://github.com/NixOS/nixpkgs/pull/166784#issuecomment-1086762659 the current pytorch (1.10) fails with 11.1 and 11.5, but has been confirmed to work with 11.3 and 11.4. That PR will be probably merged tomorrow, but just in case, a workaround that works could be:

```nix
final: prev: {
  cudatoolkit_11 = prev.cudatoolkit_11_4;
  cudatoolkit = final.cudatoolkit_11;
  cudnn = final.cudnn_8_3_cudatoolkit_11_4;
}
```

cc https://github.com/NixOS/nixpkgs/issues/166403#issuecomment-1084876713
