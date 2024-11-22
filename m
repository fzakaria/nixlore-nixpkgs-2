From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8188fu: init at 2022-06-11
Date: Fri, 22 Nov 2024 09:21:01 +0000
Message-ID: <186733.rc1853585167@nixpkgs.nixlore.dev>
In-Reply-To: <186733.patch.71b0a4b2d720@nixpkgs.nixlore.dev>
References: <186733@nixpkgs.nixlore.dev> <186733.patch.71b0a4b2d720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186733#discussion_r1853585167
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8188fu/default.nix b/pkgs/os-specific/linux/rtl8188fu/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "rtl8188fu-${kernel.version}-${version}";
> +  version = "2022-06-11";
> +
> +  src = fetchFromGitHub ({
> +    owner = "kelebek333";
> +    repo = "rtl8188fu";
> +  } // (if stdenv.targetPlatform.isAarch32 || stdenv.targetPlatform.isAarch64 then {

A comment explaining why ARM systems need its own rev/hash would be greatly appreciated
```suggestion
  } // (if stdenv.hostPlatform.isAarch then {
```
