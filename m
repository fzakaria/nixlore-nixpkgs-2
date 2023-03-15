From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_sunlight: init at 6.1.21
Date: Wed, 15 Mar 2023 16:23:20 +0000
Message-ID: <221129.rc1137395465@nixpkgs.nixlore.dev>
In-Reply-To: <221129.patch.7380f2c3ce14@nixpkgs.nixlore.dev>
References: <221129@nixpkgs.nixlore.dev> <221129.patch.7380f2c3ce14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221129#discussion_r1137395465
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/sunlight-kernels.nix b/pkgs/os-specific/linux/kernel/sunlight-kernels.nix
> @@ -0,0 +1,69 @@
> [...]
> +      # Preemptive Full Tickless Kernel at 833Hz
> +      LATENCYTOP = yes;
> +
> +      PREEMPT = lib.mkOverride 60 yes;
> +      PREEMPT_VOLUNTARY = lib.mkForce no;
> +      PREEMPT_NONE = lib.mkForce no;
> +
> +      HZ = freeform "833";

This is oddly specific, where does this value come from?
