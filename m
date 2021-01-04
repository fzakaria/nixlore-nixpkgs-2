From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxd: disable cgroup v2 when LXD is active
Date: Mon, 04 Jan 2021 17:20:17 +0000
Message-ID: <108380.rc551454753@nixpkgs.nixlore.dev>
In-Reply-To: <108380.rc551445756@nixpkgs.nixlore.dev>
References: <108380@nixpkgs.nixlore.dev> <108380.rc551445756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108380#discussion_r551454753
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/lxd.nix b/nixos/modules/virtualisation/lxd.nix
> @@ -100,6 +100,10 @@ in
>        packages = [ cfg.lxcPackage ];
>      };
>  
> +    # TODO: remove once LXD gets proper support for cgroupsv2
> +    # (currently most of the e.g. CPU accounting stuff doesn't work)
> +    systemd.enableUnifiedCgroupHierarchy = false;

Unfortunately, I haven't been able to find any tracking issue - though I've found e.g. https://github.com/lxc/lxd/pull/8146, which suggests that CPU accounting _should work_ - I guess it'll all be deployed with the next LXD's version.
