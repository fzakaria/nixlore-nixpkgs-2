From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/netboot: repair testing
Date: Sat, 17 Feb 2024 00:01:46 +0000
Message-ID: <228346.rc1493086881@nixpkgs.nixlore.dev>
In-Reply-To: <228346.patch.fd110f5fea05@nixpkgs.nixlore.dev>
References: <228346@nixpkgs.nixlore.dev> <228346.patch.fd110f5fea05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228346#discussion_r1493086881
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/boot.nix b/nixos/tests/boot.nix
> @@ -104,6 +104,15 @@ in {
> [...]
>  
> +    directNetboot = makeTest {
> +      name = "directboot-netboot";
> +      nodes.machine = {
> +        imports = [ ../modules/installer/netboot/netboot-minimal.nix ];
> +        virtualisation.memorySize = 4096;
> +      };
> +      testScript = "machine.fail('stat /dev/vda')";

We can probably do better than this. What about checking whether the nix store is mounted via a loop device? That's more of a key characteristic of netboot for me.
