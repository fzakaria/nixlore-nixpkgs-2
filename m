From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onedriver: init at 0.13.0-2
Date: Fri, 13 Oct 2023 10:27:20 +0000
Message-ID: <259753.rc1358082232@nixpkgs.nixlore.dev>
In-Reply-To: <259753.rc1357096906@nixpkgs.nixlore.dev>
References: <259753@nixpkgs.nixlore.dev> <259753.rc1357096906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259753#discussion_r1358082232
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

Sure 😃

`rec` isn't "bad", but it can lead to infinite recursion, which isn't possible with `let ... in` bindings.

Personally, I use `rec` when I just need to refer to one attribute in the same set, but if it's more, I find `let` bindings more readable.
