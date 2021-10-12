From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Tue, 12 Oct 2021 18:08:51 +0000
Message-ID: <126990.rc727378469@nixpkgs.nixlore.dev>
In-Reply-To: <126990@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#discussion_r727378469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgxsdk/default.nix b/pkgs/os-specific/linux/sgxsdk/default.nix
> @@ -3,39 +3,41 @@
> [...]
> -  dontConfigure = true;
> +
>    prePatch = ''
> -    patchShebangs ./linux/installer/bin/build-installpkg.sh \
> -      ./linux/installer/common/sdk/{createTarball.sh,install.sh}
> +    patchShebangs ./linux/installer/bin/build-installpkg.sh
> +    patchShebangs ./linux/installer/common/sdk/createTarball.sh
> +    patchShebangs ./linux/installer/common/sdk/install.sh

```suggestion
    patchShebangs linux/installer/bin/build-installpkg.sh \
      linux/installer/common/sdk/createTarball.sh \
      linux/installer/common/sdk/install.sh
```
