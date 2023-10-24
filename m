From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vpp: init at 23.06
Date: Tue, 24 Oct 2023 22:05:21 +0000
Message-ID: <256601.rc1370864163@nixpkgs.nixlore.dev>
In-Reply-To: <256601.patch.eaf95021d2e6@nixpkgs.nixlore.dev>
References: <256601@nixpkgs.nixlore.dev> <256601.patch.eaf95021d2e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256601#discussion_r1370864163
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/vpp/default.nix b/pkgs/servers/vpp/default.nix
> @@ -0,0 +1,152 @@
> [...]
> +      url = "https://fast.dpdk.org/rel/dpdk-${version}.tar.xz";
> +      sha256 = "sha256-n2Tf3gdf21cIy2Leg4uP+4kVdf7R4dKusma6yj38m+o";
> +    };
> +  });
> +
> +  rdma-core' = rdma-core.overrideAttrs (old: rec {
> +    cmakeFlags = old.cmakeFlags ++ [
> +      "-DENABLE_STATIC=1"

No need to build the shared libraries.
```suggestion
      "-DENABLE_STATIC=1"
      "-DBUILD_SHARED_LIBS:BOOL=false"
```
