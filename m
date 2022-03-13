From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql-shell: init at 8.0.28
Date: Sun, 13 Mar 2022 00:30:42 +0000
Message-ID: <161342.rc825368377@nixpkgs.nixlore.dev>
In-Reply-To: <161342.rc825351037@nixpkgs.nixlore.dev>
References: <161342@nixpkgs.nixlore.dev> <161342.rc825351037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161342#discussion_r825368377
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -575,6 +575,16 @@ with pkgs;
> [...]
> +  mysql-shell = callPackage ../development/tools/mysql-shell {
> +    inherit (darwin) cctools developer_cmds DarwinTools;
> +    inherit (darwin.apple_sdk.frameworks) CoreServices;
> +    boost = boost173; # Configure checks for specific version.
> +    protobuf = protobuf3_11;
> +    icu =  icu67;
> +    v8 = v8_8_x;
> +    python = python39;

It needs to be Python 3. How about `python = python3` ?
