From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-hypervisor-firmware: init at 0.4.2
Date: Wed, 29 Mar 2023 08:53:18 +0000
Message-ID: <223168.rc1151605342@nixpkgs.nixlore.dev>
In-Reply-To: <223168.patch.5cc9cef25d20@nixpkgs.nixlore.dev>
References: <223168@nixpkgs.nixlore.dev> <223168.patch.5cc9cef25d20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223168#discussion_r1151605342
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix b/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +, targetPlatform
> +, lld
> +}:
> +
> +let
> +  arch = targetPlatform.qemuArch;
> +
> +  target = ./. + "/${arch}-unknown-none.json";

Breaks nixpkgs-review on aarch64-darwin:

```
error: opening file '/Users/user/.cache/nixpkgs-review/pr/nixpkgs/pkgs/applications/virtualization/rust-hypervisor-firmware/aarch64-unknown-none.json': No such file or directory
```
