From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple_sdks: init with 11.1, 11.3, 12.1, 12.3, 13.1, and 13.3
Date: Mon, 01 May 2023 13:11:15 +0000
Message-ID: <229210.rc1181562433@nixpkgs.nixlore.dev>
In-Reply-To: <229210@nixpkgs.nixlore.dev>
References: <229210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229210#discussion_r1181562433
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-13/default.nix b/pkgs/os-specific/darwin/apple-sdk-13/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +    if stdenv.isAarch64 then stdenv
> +    else
> +      (overrideCC stdenv cc).override {
> +        targetPlatform = stdenv.targetPlatform // {
> +          darwinMinVersion = "10.12";
> +          darwinSdkVersion = "13.3";
> +        };
> +      };

```suggestion
    (overrideCC stdenv cc).override {
      targetPlatform = stdenv.targetPlatform // {
        darwinMinVersion = "10.12";
        darwinSdkVersion = "13.3";
      };
    };
```

Assuming the default SDK will remain 11.0 on aarch64-darwin, this should be made unconditional. I’ve made the change locally to test, but there are a lot of rebuilds. I think MoltenVK is failing to build on aarch64-darwin because it is getting an 11.0 SDK `stdenv` with 13.3 SDK frameworks.
