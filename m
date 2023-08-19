From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writeDarwinBundle: use binary wrapper
Date: Sat, 19 Aug 2023 02:22:54 +0000
Message-ID: <249268.rc1299014884@nixpkgs.nixlore.dev>
In-Reply-To: <249268.rc1295841153@nixpkgs.nixlore.dev>
References: <249268@nixpkgs.nixlore.dev> <249268.rc1295841153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249268#discussion_r1299014884
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-darwin-bundle/write-darwin-bundle.nix b/pkgs/build-support/make-darwin-bundle/write-darwin-bundle.nix
> @@ -17,23 +17,30 @@ in writeScriptBin "write-darwin-bundle" ''
> [...]
> -
> -    chmod +x "$prefix/Applications/$name.app/Contents/MacOS/$name"
> +    if [[ -n "$execArgs" ]]; then
> +      (
> +        source ${makeBinaryWrapper}/nix-support/setup-hook
> +        # WORKAROUND: makeBinaryWrapper fails when -u is set
> +        set +u
> +        makeBinaryWrapper "$binary" "$bundleExecutable" --add-flags "$execArgs"

The issue lies in `makeBinaryWrapper` which I was planning to fix in a separate PR as that would cause a lot of rebuilds and most likely need to target `staging` as well
