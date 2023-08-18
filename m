From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: fix musl patches
Date: Fri, 18 Aug 2023 13:29:06 +0000
Message-ID: <249802.rc1298454435@nixpkgs.nixlore.dev>
In-Reply-To: <249802.patch.b70670ccce58@nixpkgs.nixlore.dev>
References: <249802@nixpkgs.nixlore.dev> <249802.patch.b70670ccce58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249802#discussion_r1298454435
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -31,6 +31,9 @@ let
>    let
>      atLeast = lib.versionAtLeast version;
>      olderThan = lib.versionOlder version;
> +    # range is (inclusive, exclusive)
> +    between = verLow: verHigh:
> +      (lib.versionAtLeast version verLow && lib.versionOlder version verHigh);

this isn't used?
