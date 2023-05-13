From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giada: unstable-2021-09-24 -> 0.24.0
Date: Sat, 13 May 2023 17:57:16 +0000
Message-ID: <231389.rc1193019700@nixpkgs.nixlore.dev>
In-Reply-To: <231389.patch.b86fd13f26a5@nixpkgs.nixlore.dev>
References: <231389@nixpkgs.nixlore.dev> <231389.patch.b86fd13f26a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231389#discussion_r1193019700
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/giada/default.nix b/pkgs/applications/audio/giada/default.nix
> @@ -1,35 +1,48 @@
> [...]
>      fetchSubmodules = true;
>    };
>  
> +  patches = [
> +    # Remove when updating to the next release, this PR is already merged
> +    # Fix fmt type error: https://github.com/monocasual/giada/pull/635
> +    (fetchpatch {
> +      url = "https://github.com/monocasual/giada/commit/032af4334f6d2bb7e77a49e7aef5b4c4d696df9a.patch";

```suggestion
      name = "fix-fmt-type-error.patch";
      url = "https://github.com/monocasual/giada/commit/032af4334f6d2bb7e77a49e7aef5b4c4d696df9a.patch";
```
