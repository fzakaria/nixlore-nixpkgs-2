From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaFlags: rewrite to capture all architectures and fix NixOS#215436
Date: Thu, 23 Feb 2023 20:56:05 +0000
Message-ID: <217367.rc1116239380@nixpkgs.nixlore.dev>
In-Reply-To: <217367.rc1115233907@nixpkgs.nixlore.dev>
References: <217367@nixpkgs.nixlore.dev> <217367.rc1115233907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217367#discussion_r1116239380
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

Yeah, it's a relatively minor style thing but let's go with in-line. `let nul = []` just feels a bit verbose imho.
