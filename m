From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql-shell: init at 8.0.28
Date: Mon, 11 Apr 2022 09:05:02 +0000
Message-ID: <161342.rc847104327@nixpkgs.nixlore.dev>
In-Reply-To: <161342.patch.bdfa8c5bdfe4@nixpkgs.nixlore.dev>
References: <161342@nixpkgs.nixlore.dev> <161342.patch.bdfa8c5bdfe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161342#discussion_r847104327
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -593,6 +593,16 @@ with pkgs;
> [...]
> +  mysql-shell = callPackage ../development/tools/mysql-shell {
> +    inherit (darwin) cctools developer_cmds DarwinTools;
> +    inherit (darwin.apple_sdk.frameworks) CoreServices;
> +    boost = boost173; # Configure checks for specific version.
> +    protobuf = protobuf3_11;
> +    icu =  icu67;
> +    v8 = v8_8_x;
> +    python = python3;

If the package is not part of pythonPackages we can just use python3 as an input.
