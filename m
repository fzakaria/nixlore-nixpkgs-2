From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Wed, 21 Jul 2021 10:21:33 +0000
Message-ID: <126990.rc673849912@nixpkgs.nixlore.dev>
In-Reply-To: <126990.r711493614@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev> <126990.r711493614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#discussion_r673849912
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgxsdk/default.nix b/pkgs/os-specific/linux/sgxsdk/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +    sha256 = "1cr2mkk459s270ng0yddgcryi0zc3dfmg9rmdrdh9mhy2mc1kx0g";
> +    fetchSubmodules = true;
> +  };
> +  dontConfigure = true;
> +  prePatch = ''
> +    patchShebangs ./linux/installer/bin/build-installpkg.sh
> +    patchShebangs ./linux/installer/common/sdk/createTarball.sh
> +    patchShebangs ./linux/installer/common/sdk/install.sh

```suggestion
  postPatch = ''
    patchShebangs linux/installer/bin/build-installpkg.sh \
      linux/installer/common/sdk/{createTarball.sh,install.sh}
```
