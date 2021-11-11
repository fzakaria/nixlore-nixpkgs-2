From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Thu, 11 Nov 2021 16:49:12 +0000
Message-ID: <126990.rc747661234@nixpkgs.nixlore.dev>
In-Reply-To: <126990.patch.27ea8a9b82e1@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev> <126990.patch.27ea8a9b82e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#discussion_r747661234
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx-sdk/default.nix b/pkgs/os-specific/linux/sgx-sdk/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      name = "replace-bin-cp-with-cp.patch";
> +      url = "https://github.com/intel/linux-sgx/commit/e0db5291d46d1c124980719d63829d65f89cf2c7.patch";
> +      sha256 = "0xwlpm1r4rl4anfhjkr6fgz0gcyhr0ng46fv8iw9hfsh891yqb7z";
> +    })

```shell
substituteInPlace buildenv.mk --replace '/bin/cp' 'cp'
```
