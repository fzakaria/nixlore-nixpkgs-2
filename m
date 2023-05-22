From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird evaluation behavior with nvidia driver and broken kernels
Date: Mon, 22 May 2023 16:05:59 +0000
Message-ID: <232303.c1557498307@nixpkgs.nixlore.dev>
In-Reply-To: <232303@nixpkgs.nixlore.dev>
References: <232303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232303#issuecomment-1557498307
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked with the flake and that is behaving correctly as well, however when I try to run `nixpkgs-review` on an old PR it still tries building the broken kernel:

`NIXPKGS_ALLOW_UNFREE=1 nix run nixpkgs#nixpkgs-review -- pr 232982`:
```console
       > error: unused option: REFCOUNT_FULL
       > warning: unused option: SECURITY_WRITABLE_HOOKS
       > warning: unused option: STRICT_DEVMEM
       For full logs, run 'nix log /nix/store/q4yd98147b318i67k7gahig7g9hwx6ya-linux-config-5.4.242.drv'.
error: 1 dependencies of derivation '/nix/store/2qazhjdy6kjakpc4m5mlws4m1q3aw1n7-linux-5.4.242.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gag9gpiig3rp0pr38ccys2ddhb30ld0c-nvidia-open-5.4.242-525.47.26.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3kh63rw7mqsq6sdwbwwfjaav3v3qn9iq-nvidia-x11-525.47.26-5.4.242.drv' failed to build
```

-----------

Turns out that [nixpkgs-review enables `allowBroken`](https://github.com/Mic92/nixpkgs-review/blob/0a0e242ac01977aba4085b4786ea9be94573c013/nixpkgs_review/buildenv.py#L37) - So now I am second-guessing myself on whether I was imagining the behavior in the OP or whether there is a cache issue.
