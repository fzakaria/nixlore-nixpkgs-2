From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Fri, 17 Sep 2021 18:51:15 +0000
Message-ID: <128749.rc711280892@nixpkgs.nixlore.dev>
In-Reply-To: <128749.rc708789253@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev> <128749.rc708789253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#discussion_r711280892
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnodemodules/default.nix b/pkgs/build-support/fetchnodemodules/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +            node_modules
> +    else
> +        # Copy all modules into a directory
> +        mkdir -p $out/lib
> +        cp -r node_modules $out/lib
> +
> +        # Expose executables in node_modules/.bin
> +        if [[ -n $exposeBin ]]; then

(Sorry for the late response)

Yes, exactly. It's mostly there for convenience since some build scripts attempt to run those commands directly. I can do just fine without them, but we still need to resolve the other reproducibility issues.
