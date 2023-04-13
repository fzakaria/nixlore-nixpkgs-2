From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dssp: 4.0.5 -> 4.2.2.1
Date: Thu, 13 Apr 2023 22:31:21 +0000
Message-ID: <221957.rc1166088181@nixpkgs.nixlore.dev>
In-Reply-To: <221957.patch.62943901ddf7@nixpkgs.nixlore.dev>
References: <221957@nixpkgs.nixlore.dev> <221957.patch.62943901ddf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221957#discussion_r1166088181
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/dssp/default.nix b/pkgs/applications/science/biology/dssp/default.nix
> @@ -1,19 +1,31 @@
> [...]
> +    # dssp 4.2.2.1 requires specific version "5.0.8" of libcifpp
> +    version = "5.0.8";
> +    src = fetchFromGitHub {
> +      owner = oldAttrs.src.owner;
> +      repo = oldAttrs.src.repo;
> +      rev = "v{version}";
> +      sha256 = "sha256-KJGcopGhCWSl+ElG3BPJjBf/kvYJowOHxto6Ci1IMco=";
> +    };

```suggestion
    src = oldAttrs.src.override {
      rev = "v{version}";
      sha256 = "sha256-KJGcopGhCWSl+ElG3BPJjBf/kvYJowOHxto6Ci1IMco=";
    };
```
