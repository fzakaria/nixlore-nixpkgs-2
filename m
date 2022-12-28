From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] repro-get: init at 0.2.1
Date: Wed, 28 Dec 2022 18:02:00 +0000
Message-ID: <207988.rc1058513490@nixpkgs.nixlore.dev>
In-Reply-To: <207988.patch.1556f4920ab5@nixpkgs.nixlore.dev>
References: <207988@nixpkgs.nixlore.dev> <207988.patch.1556f4920ab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207988#discussion_r1058513490
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/repro-get/default.nix b/pkgs/tools/package-management/repro-get/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    installShellCompletion --cmd repro-get \
> +      --bash <($out/bin/repro-get completion bash) \
> +      --fish <($out/bin/repro-get completion fish) \
> +      --zsh <($out/bin/repro-get completion zsh)
> +  '';
> +
> +  passthru.tests = {
> +    "pkg-version" = repro-get.overrideAttrs (old: {

Almost forgot; the `name` needs to include the hash of the original drv, in order to achieve the same behavior as `invalidateFetcherByDrvHash`: we want _all_ changes to the original package + closure to trigger a new build, as is achieved by changing the output path via `name`.

```suggestion
    "pkg-version" = repro-get.overrideAttrs (old: {
      # see invalidateFetcherByDrvHash
      name = "${repro-get.pname}-${builtins.unsafeDiscardStringContext (lib.substring 0 12 (baseNameOf repro-get.drvPath))}";
```
