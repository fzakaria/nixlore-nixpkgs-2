From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hid-ite8291r3: init at unstable-2022-06-01
Date: Mon, 25 Jul 2022 13:29:39 +0000
Message-ID: <182719.rc928886325@nixpkgs.nixlore.dev>
In-Reply-To: <182719.patch.b0873c032d74@nixpkgs.nixlore.dev>
References: <182719@nixpkgs.nixlore.dev> <182719.patch.b0873c032d74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182719#discussion_r928886325
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hid-ite8291r3/default.nix b/pkgs/os-specific/linux/hid-ite8291r3/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = kernel.moduleBuildDependencies;
> +
> +  makeFlags = kernel.makeFlags ++ [
> +    "-C"
> +    "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> +    "M=$(sourceRoot)"

```suggestion
    "M=$PWD"
```
if we are in the directory we can simplify this
