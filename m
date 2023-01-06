From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avalanchego: init at 1.9.7
Date: Fri, 06 Jan 2023 14:34:20 +0000
Message-ID: <208376.rc1063483184@nixpkgs.nixlore.dev>
In-Reply-To: <208376.patch.f2c75f068dad@nixpkgs.nixlore.dev>
References: <208376@nixpkgs.nixlore.dev> <208376.patch.f2c75f068dad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208376#discussion_r1063483184
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/avalanchego/default.nix b/pkgs/applications/networking/avalanchego/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  # go mod vendor has a bug, see: https://github.com/golang/go/issues/57529
> +  proxyVendor = true;
> +
> +  subPackages = [ "main" ];
> +
> +  vendorHash = "sha256-43bUvEwuppizLybj32eolSdpnqGJkkdA53/uBZkCrDc=";

```suggestion
  vendorHash = if stdenv.isDarwin
    then "sha256-B3QC5IVVqyN59phG51dVm4glGZzLYt1mmlAxZXNsqTE="
    else "sha256-43bUvEwuppizLybj32eolSdpnqGJkkdA53/uBZkCrDc=";
```

We now have two vendorHashes because of two different zondax/hid dependencies.
