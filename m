From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: propagate runtime dependencies of the k3s binary
Date: Thu, 19 Nov 2020 02:02:50 +0000
Message-ID: <101739.rc526543353@nixpkgs.nixlore.dev>
In-Reply-To: <101739.patch.6eb941d8c48d@nixpkgs.nixlore.dev>
References: <101739@nixpkgs.nixlore.dev> <101739.patch.6eb941d8c48d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101739#discussion_r526543353
X-GitHub-Login: flokli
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

Couldn't these simply go to `propagatedBuildInputs`?
