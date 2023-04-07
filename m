From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] xmrig-cuda: init at 6.17.0; add CUDA options to xmrig
Date: Fri, 07 Apr 2023 13:58:16 +0000
Message-ID: <224848.c1500313983@nixpkgs.nixlore.dev>
In-Reply-To: <224848@nixpkgs.nixlore.dev>
References: <224848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224848#issuecomment-1500313983
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How is it possible to pass down cuda.architectures from service to package config?

You probably do not want to do that. Instead you might want to import nixpkgs with a global default like: `config.cudaCapabilities = [ "70" ];`. Other packages like tensorflow and pytorch respect this option.

But if you wanted to still control that from the service, you'd need to `xmrig-cuda.override { cudaPackages = myCudaPackages; }`, where `myCudaPackages` overrides `cudaFlags`:

```
myCudaPackages = cudaPackages.overrideScope' (final: prev: { 
  cudaFlags = prev.cudaFlags // {
    cudaCapabilities = [ "70" ];
    enableForwardCompat = ...;
  }
})
```

As you can see, this is currently hidden pretty deep, because we don't go this way too often
