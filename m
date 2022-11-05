From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrbk: Use sudo or doas based on configuration
Date: Sat, 05 Nov 2022 09:25:47 +0000
Message-ID: <191974.rc1014610440@nixpkgs.nixlore.dev>
In-Reply-To: <191974.rc1002765040@nixpkgs.nixlore.dev>
References: <191974@nixpkgs.nixlore.dev> <191974.rc1002765040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191974#discussion_r1014610440
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/btrbk-doas.nix b/nixos/tests/btrbk-doas.nix
> @@ -0,0 +1,114 @@
> [...]
> +    publicKey = ''
> +      ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHHxQHThDpD9/AMWNqQer3Tg9gXMb2lTZMn0pelo8xyv
> +    '';
> +  in
> +  {
> +    name = "btrbk-doas";
> +    meta = with pkgs.lib; {
> +      maintainers = with maintainers; [ symphorien tu-maurice ];

Well yeah, because the test is a duplicate of the original btrfs (with sudo) test, except for me activating doas instead of sudo in the VM configuration.
