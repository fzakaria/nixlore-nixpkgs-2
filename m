From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustPackage: add assert for verifyCargoDeps
Date: Sun, 14 Feb 2021 08:59:32 +0000
Message-ID: <113053.rc575777164@nixpkgs.nixlore.dev>
In-Reply-To: <113053.rc575775578@nixpkgs.nixlore.dev>
References: <113053@nixpkgs.nixlore.dev> <113053.rc575775578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113053#discussion_r575777164
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -51,11 +51,15 @@
> [...]
> +
> +, verifyCargoDeps ? ""
>  , ... } @ args:
>  
>  assert cargoVendorDir == null -> !(cargoSha256 == "" && cargoHash == "");
>  assert buildType == "release" || buildType == "debug";
>  
> +assert verifyCargoDeps != "" -> throw "`verifyCargoDeps` is not needed as it is the default";

No? Not sure if I'm misunderstanding what you're asking but `verifyCargoDeps` is a no op anyway?
