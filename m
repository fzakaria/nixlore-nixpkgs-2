From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onedriver: init at 0.13.0-2
Date: Thu, 12 Oct 2023 16:43:06 +0000
Message-ID: <259753.rc1357096906@nixpkgs.nixlore.dev>
In-Reply-To: <259753.r1674629206@nixpkgs.nixlore.dev>
References: <259753@nixpkgs.nixlore.dev> <259753.r1674629206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259753#discussion_r1357096906
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/onedriver/default.nix b/pkgs/applications/networking/onedriver/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  version = "0.13.0-2";
> +
> +  src = fetchFromGitHub {
> +      owner = "jstaf";
> +      repo = "onedriver";
> +      rev = "v${version}";
> +      hash = "sha256-Bcjgmx9a4pTRhkzR3tbOB6InjvuH71qomv4t+nRNc+w=";
> +  };

suggestion:

```suggestion
let 
  pname = "onedriver";
  version = "0.13.0-2";
  
  src = fetchFromGitHub {
      owner = "jstaf";
      repo = "${pname}";
      rev = "v${version}";
      hash = "sha256-Bcjgmx9a4pTRhkzR3tbOB6InjvuH71qomv4t+nRNc+w=";
  };
in buildGoModule {
 inherit pname version src;
```
