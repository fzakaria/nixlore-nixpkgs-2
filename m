From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.builder: provide NixOS module options for macos-builder.nix
Date: Tue, 06 Jun 2023 17:27:43 +0000
Message-ID: <224479.rc1220050986@nixpkgs.nixlore.dev>
In-Reply-To: <224479.patch.397d405f1160@nixpkgs.nixlore.dev>
References: <224479@nixpkgs.nixlore.dev> <224479.patch.397d405f1160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224479#discussion_r1220050986
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
> @@ -24,156 +24,171 @@ in
> [...]
> +      })
> +    '';
>  
> -  virtualisation = {
> -    diskSize = 20 * 1024;
> +    virtualisation = {
> +      diskSize = cfg.diskSize;
> +      memorySize = cfg.memorySize;

Why not use `virtualisation.diskSize` and `virtualisation.memorySize` directly? Those are standard options, so reusing them keeps things simple and consistent between use cases of NixOS.
