From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-policy-agent: 0.32.1 -> 0.33.1
Date: Thu, 07 Oct 2021 19:17:03 +0000
Message-ID: <140769.rc724463712@nixpkgs.nixlore.dev>
In-Reply-To: <140769.patch.cd8b4d3ba988@nixpkgs.nixlore.dev>
References: <140769@nixpkgs.nixlore.dev> <140769.patch.cd8b4d3ba988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140769#discussion_r724463712
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/open-policy-agent/default.nix b/pkgs/development/tools/open-policy-agent/default.nix
> @@ -1,26 +1,55 @@
> [...]
> +, buildGoModule
> +, fetchFromGitHub
> +
> +# Below you can add go tags.
> +# You can enable wasm evaluation by adding "opa_wasm" at the cost of
> +# reproducability and slightly longer build and testing.
> +# If you only use open-policy-agent wasm compiling you don't need this.
> +, tags ? [ ]

Why not use a boolean flag for this?

```suggestion
, enableOpaWasm ? false
```
