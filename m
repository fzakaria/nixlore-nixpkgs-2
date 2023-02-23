From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaFlags: rewrite to capture all architectures and fix NixOS#215436
Date: Thu, 23 Feb 2023 04:50:40 +0000
Message-ID: <217367.rc1115233907@nixpkgs.nixlore.dev>
In-Reply-To: <217367.patch.dddc103fdbf1@nixpkgs.nixlore.dev>
References: <217367@nixpkgs.nixlore.dev> <217367.patch.dddc103fdbf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217367#discussion_r1115233907
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/flags.nix b/pkgs/development/compilers/cudatoolkit/flags.nix
> @@ -13,66 +24,120 @@ let
> [...]
> +      # op :: List String -> Gpu -> List String
> +      op = acc: x: acc ++ (lists.singleton x.computeCapability);
> +      # nul :: List String
> +      nul = [ ];
> +      # pred :: Gpu -> String
> +      pred = gpu: gpu.archName;
> +    in
> +    lists.groupBy' op nul pred supportedGpus;

What's the purpose of these let bindings?
