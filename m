From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] teleport: 11.3.4 -> 12.0.2, reintroduce teleport_11
Date: Mon, 27 Feb 2023 07:34:19 +0000
Message-ID: <217852.rc1118371489@nixpkgs.nixlore.dev>
In-Reply-To: <217852.patch.e831a3da9883@nixpkgs.nixlore.dev>
References: <217852@nixpkgs.nixlore.dev> <217852.patch.e831a3da9883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217852#discussion_r1118371489
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/teleport.nix b/nixos/tests/teleport.nix
> @@ -64,36 +75,41 @@ let
> [...]
> -    meta.maintainers = with pkgs.lib.maintainers; [ ymatsiuk ];
> -    nodes = { inherit minimal; };
> +lib.concatMapAttrs
> +  (name: package: {
> +    "minimal_${name}" = makeTest {
> +      # minimal setup should always work
> +      name = "teleport-minimal-setup";
> +      meta.maintainers = with pkgs.lib.maintainers; [ ymatsiuk ];

```suggestion
      meta.maintainers = with pkgs.lib.maintainers; [ justinas ];
```

Do you mind? I'm not using teleport anymore.
