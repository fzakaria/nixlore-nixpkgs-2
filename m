From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bore: init at 0.3.3
Date: Tue, 06 Jul 2021 15:45:43 +0000
Message-ID: <129295.rc664675527@nixpkgs.nixlore.dev>
In-Reply-To: <129295.patch.6b3be7f593d9@nixpkgs.nixlore.dev>
References: <129295@nixpkgs.nixlore.dev> <129295.patch.6b3be7f593d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129295#discussion_r664675527
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/bore/default.nix b/pkgs/tools/networking/bore/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  # FIXME can’t test --all-targets and --doc in a single invocation
> +  cargoTestFlags = "--features std --all-targets --workspace";
> +
> +  nativeBuildInputs = [ installShellFiles ] ++ lib.optional stdenv.isDarwin [
> +    llvmPackages.libclang
> +  ];
> +
> +  buildInputs = lib.optional stdenv.isDarwin [

```suggestion
  buildInputs = lib.optionals stdenv.isDarwin [
```
