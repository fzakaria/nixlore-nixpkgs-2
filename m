From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: config.zswap
Date: Tue, 13 Apr 2021 13:37:25 +0000
Message-ID: <119244.c818742456@nixpkgs.nixlore.dev>
In-Reply-To: <119244@nixpkgs.nixlore.dev>
References: <119244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119244#issuecomment-818742456
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to remind people who find this issue, a custom kernel could be necessary depending on the options you want to use, e.g.:
```.nix
{ boot.kernelPatches =
  optional (config.swapDevices != []) {
    name = "zswap";
    patch = null;
    extraConfig = ''
      Z3FOLD y
      CRYPTO_LZ4 y
    '';
  };
}
```

@ShamrockLee thanks for bringing this up again - do you have any code for such a module lying around?
