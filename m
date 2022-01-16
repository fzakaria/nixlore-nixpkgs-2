From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan: 1.2.189.1 -> 1.2.198.0
Date: Sun, 16 Jan 2022 16:30:19 +0000
Message-ID: <155163.rc785465627@nixpkgs.nixlore.dev>
In-Reply-To: <155163.patch.f19a3884bccc@nixpkgs.nixlore.dev>
References: <155163@nixpkgs.nixlore.dev> <155163.patch.f19a3884bccc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155163#discussion_r785465627
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vulkan-validation-layers/default.nix b/pkgs/development/tools/vulkan-validation-layers/default.nix
> @@ -54,19 +22,22 @@ let
> [...]
>  
>    # If we were to use "dev" here instead of headers, the setupHook would be
>    # placed in that output instead of "out".
>    outputs = ["out" "headers"];
>    outputInclude = "headers";
>  
> -  src = (assert version == vulkan-headers.version;
> +  src = (assert version == vulkan-headers.version

Could be nicer with something like
```nix
assert (lib.all (pkg: pkg.version == version) [vulkan-headers glslang spirv-tools spirv-headers])
```
