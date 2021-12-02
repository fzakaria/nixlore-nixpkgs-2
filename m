From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu, runInLinuxVM: fix KVM availability check
Date: Thu, 02 Dec 2021 08:55:56 +0000
Message-ID: <125948.c984421029@nixpkgs.nixlore.dev>
In-Reply-To: <125948@nixpkgs.nixlore.dev>
References: <125948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125948#issuecomment-984421029
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These changes broke the Darwin build, but simply because there's no `libexec`: https://hydra.nixos.org/build/159925938/nixlog/1
> 
> ```
> cp: cannot create regular file '/nix/store/60s7gdxrrlyn8dm7d73v6r439v798kkc-qemu-6.1.0/libexec/emit-kvm-warnings': No such file or directory
> ```
> 
> However, I wonder what `qemu-kvm` should do at all on Darwin. If our tests depend on it, and we want to maybe support running tests on Darwin in the future, the wrapper should stay and do something useful, I think?
> 
> I believe `-enable-kvm` [is the same as](https://gitlab.com/qemu-project/qemu/-/blob/682aa69b1f4dd5f2905a94066fa4c853adc33251/softmmu/vl.c#L3348-3350) `-accel kvm`? Maybe the wrapper can do `-accel hvf` on Darwin? Regardless, the warning should be disabled on Darwin. Telling users to install KVM makes no sense.

see https://github.com/NixOS/nixpkgs/pull/148251
