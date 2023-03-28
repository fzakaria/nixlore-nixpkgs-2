From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-hypervisor-firmware: init at 0.4.2
Date: Tue, 28 Mar 2023 15:09:27 +0000
Message-ID: <223168.rc1150774634@nixpkgs.nixlore.dev>
In-Reply-To: <223168.patch.5cc9cef25d20@nixpkgs.nixlore.dev>
References: <223168@nixpkgs.nixlore.dev> <223168.patch.5cc9cef25d20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223168#discussion_r1150774634
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix b/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  cross = import ../../../.. {
> +    system = hostPlatform.system;
> +    crossSystem = lib.systems.examples."${arch}-embedded" // {
> +      rustc.config = "${arch}-unknown-none";
> +      rustc.platform = builtins.fromJSON (
> +        builtins.readFile target
> +      );

```suggestion
      rustc.platform = lib.importJSON target;
```
