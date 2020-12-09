From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: propagate runtime dependencies of the k3s binary
Date: Wed, 09 Dec 2020 07:37:58 +0000
Message-ID: <101739.rc539073352@nixpkgs.nixlore.dev>
In-Reply-To: <101739.rc526543353@nixpkgs.nixlore.dev>
References: <101739@nixpkgs.nixlore.dev> <101739.rc526543353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101739#discussion_r539073352
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
> @@ -205,9 +205,18 @@ let
> [...]
> 
> +      # leave a reference to everything that is packaged in the cli that it
> +      # then unpacks and uses at runtime, otherwise we could be missing runtime
> +      # dependencies
> +      cat > $out/.deps/nix-runtime-deps-refs <<EOF
> +        ${k3sPlugins}
> +        ${k3sBuildStage1}
> +        ${runc}

Yup, indeed that works!

I had it in my head that `propagatedBuildInputs` would somehow only work for a build dependency, not also sneaking in a runtime dependency, but as you rightly pointed out, it does what I want.

Updated with that change, thanks!
