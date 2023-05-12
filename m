From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sea-orm-cli: init at 0.11.3
Date: Fri, 12 May 2023 08:26:12 +0000
Message-ID: <231339.rc1192068842@nixpkgs.nixlore.dev>
In-Reply-To: <231339.patch.75087d518adb@nixpkgs.nixlore.dev>
References: <231339@nixpkgs.nixlore.dev> <231339.patch.75087d518adb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231339#discussion_r1192068842
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sea-orm-cli/default.nix b/pkgs/development/tools/sea-orm-cli/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchCrate {
> +    inherit pname version;
> +    hash = "sha256-VRSdPsjRubJOsjdAxdnFCM9VmAVwGkXDvpXT4GF2jxY=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ openssl ];

```suggestion
  buildInputs = [ openssl ]
    ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.SystemConfiguration ];
```
