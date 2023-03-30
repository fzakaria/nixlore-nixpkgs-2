From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add Vosk offline speech recognition service
Date: Thu, 30 Mar 2023 14:33:48 +0000
Message-ID: <186917.rc1153359765@nixpkgs.nixlore.dev>
In-Reply-To: <186917.patch.aaefc98afe23@nixpkgs.nixlore.dev>
References: <186917@nixpkgs.nixlore.dev> <186917.patch.aaefc98afe23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186917#discussion_r1153359765
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/vosk/default.nix b/pkgs/tools/audio/vosk/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    "EXT=${let ext = stdenv.hostPlatform.extensions.sharedLibrary; in lib.substring 1 (lib.stringLength ext - 1) ext}"
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  installPhase = ''
> +    install -D libvosk${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/libvosk${stdenv.hostPlatform.extensions.sharedLibrary}
> +    '';

```suggestion
  '';
```
