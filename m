From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu-vm device name cleanup
Date: Fri, 03 Jul 2020 23:24:26 +0000
Message-ID: <92205.rc449718716@nixpkgs.nixlore.dev>
In-Reply-To: <92205.patch.e74755c42218@nixpkgs.nixlore.dev>
References: <92205@nixpkgs.nixlore.dev> <92205.patch.e74755c42218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92205#discussion_r449718716
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -542,25 +562,19 @@ in
>      ];
>  
>      virtualisation.qemu.drives = mkMerge [
> +      [{
> +        file = "$NIX_DISK_IMAGE";

I propose to give this a name too:

```suggestion
        name = "root";
        file = "$NIX_DISK_IMAGE";
```

Maybe then we can even change the `type = types.nullOr types.str;` above into just `type = types.str;`?
