From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv: fix build with clang 16 and on x86_64-darwin
Date: Wed, 26 Jul 2023 03:10:33 +0000
Message-ID: <245452.rc1274326279@nixpkgs.nixlore.dev>
In-Reply-To: <245452.patch.1b26b41be720@nixpkgs.nixlore.dev>
References: <245452@nixpkgs.nixlore.dev> <245452.patch.1b26b41be720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245452#discussion_r1274326279
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -82,7 +82,20 @@ let
> [...]
> +      darwinMinVersion = version;
> +    };
> +
> +  stdenv' = if swiftSupport && stdenv.isDarwin && stdenv.isx86_64
> +    then stdenv.override (old: {
> +      buildPlatform =  overrideSDK old.buildPlatform  "10.15";
> +      targetPlatform = overrideSDK old.targetPlatform "10.15";
> +      hostPlatform =   overrideSDK old.hostPlatform   "10.15";

Too much whitespace (editorconfig should catch these):

```suggestion
      buildPlatform = overrideSDK old.buildPlatform  "10.15";
      targetPlatform = overrideSDK old.targetPlatform "10.15";
      hostPlatform = overrideSDK old.hostPlatform   "10.15";
```
