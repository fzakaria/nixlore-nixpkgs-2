From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adoptopenjdk-bin: rename name to pname&version
Date: Mon, 07 Mar 2022 16:49:02 +0000
Message-ID: <162389.rc820898766@nixpkgs.nixlore.dev>
In-Reply-To: <162389.patch.9d53c38f615d@nixpkgs.nixlore.dev>
References: <162389@nixpkgs.nixlore.dev> <162389.patch.9d53c38f615d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162389#discussion_r820898766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/adoptopenjdk-bin/jdk-darwin-base.nix b/pkgs/development/compilers/adoptopenjdk-bin/jdk-darwin-base.nix
> @@ -10,9 +10,10 @@ assert (stdenv.isDarwin && stdenv.isx86_64);
> [...]
>      result = stdenv.mkDerivation {
> -  name = if sourcePerArch.packageType == "jdk"
> -    then "adoptopenjdk-${sourcePerArch.vmType}-bin-${sourcePerArch.${cpuName}.version}"
> -    else "adoptopenjdk-${sourcePerArch.packageType}-${sourcePerArch.vmType}-bin-${sourcePerArch.${cpuName}.version}";
> +  pname = if sourcePerArch.packageType == "jdk"
> +    then "adoptopenjdk-${sourcePerArch.vmType}-bin"
> +    else "adoptopenjdk-${sourcePerArch.packageType}-${sourcePerArch.vmType}-bin";
> +  version = sourcePerArch.${cpuName}.version;

```suggestion
  version = sourcePerArch.${cpuName}.version or (throw "unsupported CPU ${cpuName}");
```
