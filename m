From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autoPatchelfHook: more precise dependency ignorance
Date: Wed, 06 Apr 2022 18:31:23 +0000
Message-ID: <167397.rc844264073@nixpkgs.nixlore.dev>
In-Reply-To: <167397.patch.a7fc2f6392be@nixpkgs.nixlore.dev>
References: <167397@nixpkgs.nixlore.dev> <167397.patch.a7fc2f6392be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167397#discussion_r844264073
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -264,10 +262,16 @@ def auto_patchelf(
>      missing = [dep for dep in dependencies if not dep.found]
>  
>      # Print a summary of the missing dependencies at the end
> +    print(f"auto-patchelf: {len(missing)} dependencies not be satisfied")

nit: not be -> are not
