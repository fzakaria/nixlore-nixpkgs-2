From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.37.116 -> 1.38.109 and fix VAAPI/Vulkan
Date: Fri, 29 Apr 2022 15:04:37 +0000
Message-ID: <170655.rc861893805@nixpkgs.nixlore.dev>
In-Reply-To: <170655.patch.0c5dc9c01ac7@nixpkgs.nixlore.dev>
References: <170655@nixpkgs.nixlore.dev> <170655.patch.0c5dc9c01ac7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170655#discussion_r861893805
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
> @@ -41,63 +40,61 @@
> [...]
> +    ++ optional pulseSupport libpulseaudio
> +    ++ optional libvaSupport libva;
> +
> +  rpath = makeLibraryPath deps + ":" + makeSearchPathOutput "lib" "lib64" deps;
> +  binpath = makeBinPath deps;
> +
> +  enableFeatures = []
> +    ++ optionals enableVideoAcceleration [ "VaapiVideoDecoder" "VaapiVideoEncoder" ]

```suggestion
  enableFeatures = optionals enableVideoAcceleration [ "VaapiVideoDecoder" "VaapiVideoEncoder" ]
```
