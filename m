From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] minimal-bootstrap: component packages for `bootstrap-tools`
Date: Mon, 23 Oct 2023 16:10:21 +0000
Message-ID: <260193.rc1368928285@nixpkgs.nixlore.dev>
In-Reply-To: <260193.rc1367956901@nixpkgs.nixlore.dev>
References: <260193@nixpkgs.nixlore.dev> <260193.rc1367956901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260193#discussion_r1368928285
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/coreutils/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/coreutils/static.nix
> @@ -0,0 +1,74 @@
> [...]
> +  inherit (import ./common.nix { inherit lib; }) meta;
> +  pname = "coreutils-static";
> +  version = "9.4";
> +
> +  src = fetchurl {
> +    url = "mirror://gnu/coreutils/coreutils-${version}.tar.gz";
> +    hash = "sha256-X2ANkJOXOwr+JTk9m8GMRPIjJlf0yg2V6jHHAutmtzk=";
> +  };

> There's a motivation to prevent dependency cycles and rebuild loops, and favouring simpler code over deduplication.

Per what I wrote in https://github.com/NixOS/nixpkgs/pull/260193#discussion_r1367978807, I rather have duplication than simpler code.

My guess is that code *I* wrote was getting within @emilytrau's way, which is understandable. So I think it would be good if newer deduplication we had was driven by @emilytrau so the burden of untangling on first readthrough will be on the rest of us, not her.

In previous PRs I was saying this can wait to the end, but now I that we are getting nearer a combinatorial explosion of stuff, I am getting wary about continuing to wait.
