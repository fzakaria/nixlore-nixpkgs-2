From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica: add CUDALink support
Date: Wed, 23 Mar 2022 12:27:02 +0000
Message-ID: <164333.rc833200291@nixpkgs.nixlore.dev>
In-Reply-To: <164333.rc832759003@nixpkgs.nixlore.dev>
References: <164333@nixpkgs.nixlore.dev> <164333.rc832759003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164333#discussion_r833200291
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
> @@ -35,9 +35,25 @@
>  , xorg
>  , zlib
>  , lang ? "en"
> +, cudaSupport ? false
> +, nvidia_x11 ? null
> +, cudatoolkit ? null

```diff
- , cudaSupport ? false
+ , config
+ , cudaSupport ? config.cudaSupport or false
```

...here or (@SuperSandro2000 ? Grep shows both approaches) in top-level for consistency with `import nixpkgs { config.cudaSupport = true; }`.
