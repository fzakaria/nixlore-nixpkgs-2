From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vpp: init at 23.06
Date: Tue, 24 Oct 2023 22:09:17 +0000
Message-ID: <256601.rc1370866985@nixpkgs.nixlore.dev>
In-Reply-To: <256601.patch.eaf95021d2e6@nixpkgs.nixlore.dev>
References: <256601@nixpkgs.nixlore.dev> <256601.patch.eaf95021d2e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256601#discussion_r1370866985
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/vpp/default.nix b/pkgs/servers/vpp/default.nix
> @@ -0,0 +1,152 @@
> [...]
> +
> +  rdma-core' = rdma-core.overrideAttrs (old: rec {
> +    cmakeFlags = old.cmakeFlags ++ [
> +      "-DENABLE_STATIC=1"
> +    ];
> +  });
> +
> +  srtp' = srtp.overrideAttrs (old: rec {

```suggestion
  srtp' = srtp.overrideAttrs (old: {
```
