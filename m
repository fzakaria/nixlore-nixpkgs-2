From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: 2.5.0 -> 2.6.1
Date: Tue, 14 Feb 2023 17:15:43 +0000
Message-ID: <213990.rc1106122078@nixpkgs.nixlore.dev>
In-Reply-To: <213990.patch.2c102088fad9@nixpkgs.nixlore.dev>
References: <213990@nixpkgs.nixlore.dev> <213990.patch.2c102088fad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213990#discussion_r1106122078
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cryptsetup/default.nix b/pkgs/os-specific/linux/cryptsetup/default.nix
> @@ -10,14 +10,14 @@
> [...]
>  
>    outputs = [ "bin" "out" "dev" "man" ];
>    separateDebugInfo = true;
>  
>    src = fetchurl {
> -    url = "mirror://kernel/linux/utils/cryptsetup/v2.5/${pname}-${version}.tar.xz";
> -    sha256 = "sha256-kYSm672c5+shEVLn90GmyC8tHMDiSoTsnFKTnu4PBUI=";
> +    url = "mirror://kernel/linux/utils/cryptsetup/v2.6/${pname}-${version}.tar.xz";

```suggestion
    url = "mirror://kernel/linux/utils/cryptsetup/v${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
```
