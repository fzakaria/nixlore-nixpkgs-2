From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minidlna: fix build
Date: Fri, 30 Sep 2022 23:22:52 +0000
Message-ID: <193758.rc984998705@nixpkgs.nixlore.dev>
In-Reply-To: <193758.r1127426818@nixpkgs.nixlore.dev>
References: <193758@nixpkgs.nixlore.dev> <193758.r1127426818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193758#discussion_r984998705
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libid3tag/default.nix b/pkgs/development/libraries/libid3tag/default.nix
> @@ -29,6 +20,16 @@ stdenv.mkDerivation rec {
> [...]
> +
> +  setOutputFlags = false;
> +
> +  outputs = [ "out" "dev" ];
> +
> +  nativeBuildInputs = [ gperf_3_0 ];
> +
> +  propagatedBuildInputs = [ zlib ];

I don't think that belongs into propageted. minidlna likely only needs zlib in its buildInputs.
