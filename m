From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxPackages.{nvidia_x11, nvidia_x11_legacy470, nvidia_340}: add patches for future kernel support
Date: Sat, 13 May 2023 17:12:41 +0000
Message-ID: <231681.rc1193015157@nixpkgs.nixlore.dev>
In-Reply-To: <231681.patch.89f389dd941b@nixpkgs.nixlore.dev>
References: <231681@nixpkgs.nixlore.dev> <231681.patch.89f389dd941b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231681#discussion_r1193015157
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -42,6 +42,17 @@ rec {
>      openSha256 = "sha256-etbtw6LMRUcFoZC9EDDRrTDekV8JFRYmkp3idLaMk5g=";
>      settingsSha256 = "sha256-8KB6T9f+gWl8Ni+uOyrJKiiH5mNx9eyfCcW/RjPTQQA=";
>      persistencedSha256 = "sha256-zrstlt/0YVGnsPGUuBbR9ULutywi2wNDVxh7OhJM7tM=";
> +
> +    prePatch = "pushd kernel";
> +    postPatch = "popd";

```suggestion
    patchFlags = [ "-p1" "-d" "kernel" ];
```

```
       -d dir  or  --directory=dir
          Change to the directory dir immediately, before doing anything else.
```
