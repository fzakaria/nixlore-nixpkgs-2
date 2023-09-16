From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.manuf: init at 1.1.5
Date: Sat, 16 Sep 2023 08:27:45 +0000
Message-ID: <255080.rc1327926358@nixpkgs.nixlore.dev>
In-Reply-To: <255080.rc1327875722@nixpkgs.nixlore.dev>
References: <255080@nixpkgs.nixlore.dev> <255080.rc1327875722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255080#discussion_r1327926358
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manuf/default.nix b/pkgs/development/python-modules/manuf/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  passthru.tests = {
> +    testMacAddress = runCommand "${pname}-test" {} ''
> +      ${python3.pkgs.manuf}/bin/manuf BC:EE:7B:00:00:00 > $out
> +      [ "$(cat $out | tr -d '\n')" = "Vendor(manuf='ASUSTekC', manuf_long='ASUSTek COMPUTER INC.', comment=None)" ]
> +    '';
> +  };
> +

We can find that its dependencies are all standard libraries, but there are many packages that import implicit dependencies such as `pkg_resources` or `importlib_metadata`.
Adding this check would be a good choice since it has little overhead.
