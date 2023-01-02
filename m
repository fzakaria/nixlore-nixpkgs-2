From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidb: init at 6.5.0
Date: Mon, 02 Jan 2023 01:56:50 +0000
Message-ID: <208230.rc1059816350@nixpkgs.nixlore.dev>
In-Reply-To: <208230.patch.93aa5b07fcbe@nixpkgs.nixlore.dev>
References: <208230@nixpkgs.nixlore.dev> <208230.patch.93aa5b07fcbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208230#discussion_r1059816350
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tidb/default.nix b/pkgs/servers/tidb/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    "-X github.com/pingcap/tidb/dumpling/cli.ReleaseVersion=${version}"
> +    "-X github.com/pingcap/tidb/util/versioninfo.TiDBEdition=Community"
> +  ];
> +
> +  subPackages = [ "tidb-server" ];
> +
> +  meta = with lib; {
> +    description = "TiDB is an open-source, cloud-native, distributed, MySQL-Compatible database for elastic scale and real-time analytics";

It is wonderful when the "Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)" box is checked, however the PR fails in the clearest directive:

> meta.description should:
> - Not start with the package name.
