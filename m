From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv: fix build with clang 16 and on x86_64-darwin
Date: Tue, 25 Jul 2023 22:33:48 +0000
Message-ID: <245452.rc1274182288@nixpkgs.nixlore.dev>
In-Reply-To: <245452.patch.1b26b41be720@nixpkgs.nixlore.dev>
References: <245452@nixpkgs.nixlore.dev> <245452.patch.1b26b41be720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245452#discussion_r1274182288
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -82,7 +82,20 @@ let
> [...]
> -in stdenv.mkDerivation (finalAttrs: {
> +
> +  overrideSDK = platform: version:
> +    platform // lib.optionalAttrs (platform ? darwinMinVersion) {
> +      darwinMinVersion = version;
> +    };
> +
> +  stdenv' = if !(swiftSupport && stdenv.isDarwin && stdenv.isx86_64)

This is general code style: 

It is better to write 

```nix
if cond then branch1 else branch2
```

Instead of

```python
if !(cond) then branch2 else branch1
```
