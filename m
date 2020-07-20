From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-hypervisor: init at 0.8.0
Date: Mon, 20 Jul 2020 22:21:13 +0000
Message-ID: <93529.rc457724538@nixpkgs.nixlore.dev>
In-Reply-To: <93529.patch.26355ced1fcb@nixpkgs.nixlore.dev>
References: <93529@nixpkgs.nixlore.dev> <93529.patch.26355ced1fcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93529#discussion_r457724538
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/cloud-hypervisor/default.nix b/pkgs/applications/virtualization/cloud-hypervisor/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/cloud-hypervisor/cloud-hypervisor";
> +    description = "Open source Virtual Machine Monitor (VMM) that runs on top of KVM";
> +    changelog = "https://github.com/cloud-hypervisor/cloud-hypervisor/releases/tag/${version}";
> +    license = with licenses; [ asl20 bsd3 ];
> +    maintainers = with maintainers; [ offline ];
> +    platforms = [ "x86_64-linux" "aarch64-linux" ];

Upstream says `aarch64` is "experimental" in this release but it doesn't seem to build, maybe restrict this to `x86_64` for now?
