From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-hypervisor: 0.8.0 -> 0.14.1
Date: Sun, 04 Apr 2021 21:22:49 +0000
Message-ID: <118497.rc606855459@nixpkgs.nixlore.dev>
In-Reply-To: <118497.rc606854760@nixpkgs.nixlore.dev>
References: <118497@nixpkgs.nixlore.dev> <118497.rc606854760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118497#discussion_r606855459
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/cloud-hypervisor/default.nix b/pkgs/applications/virtualization/cloud-hypervisor/default.nix
> @@ -1,28 +1,27 @@
> [...]
>      homepage = "https://github.com/cloud-hypervisor/cloud-hypervisor";
>      description = "Open source Virtual Machine Monitor (VMM) that runs on top of KVM";
>      changelog = "https://github.com/cloud-hypervisor/cloud-hypervisor/releases/tag/v${version}";
>      license = with licenses; [ asl20 bsd3 ];
> -    maintainers = with maintainers; [ offline ];
> -    platforms = [ "x86_64-linux" ];
> +    maintainers = with maintainers; [ offline qyliss ];
> +    platforms = [ "aarch64-linux" "x86_64-linux" ];

No, cloud-hypervisor is a virtual machine monitor, which requires archtecture specific boot code.  It only supports these two architectures, and not e.g. riscv-linux
