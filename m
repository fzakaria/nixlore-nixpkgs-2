From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustPackage: add assert for verifyCargoDeps
Date: Sun, 14 Feb 2021 08:46:24 +0000
Message-ID: <113053.rc575775578@nixpkgs.nixlore.dev>
In-Reply-To: <113053.patch.816000938a43@nixpkgs.nixlore.dev>
References: <113053@nixpkgs.nixlore.dev> <113053.patch.816000938a43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113053#discussion_r575775578
X-GitHub-Login: Mic92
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

Does this still allow to set it to false?
