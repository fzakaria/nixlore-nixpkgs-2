From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: remove unzip where not needed
Date: Tue, 11 May 2021 16:11:56 +0000
Message-ID: <122580.rc630327323@nixpkgs.nixlore.dev>
In-Reply-To: <122580.rc630278529@nixpkgs.nixlore.dev>
References: <122580@nixpkgs.nixlore.dev> <122580.rc630278529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122580#discussion_r630327323
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ib/controller/default.nix b/pkgs/applications/office/ib/controller/default.nix
> @@ -1,12 +1,14 @@
> [...]
> -  src = fetchurl {
> -    url = "https://github.com/ib-controller/ib-controller/archive/${version}.tar.gz";
> -    sha256 = "17a8bcgg9z3b4y38k035hm2lgvhmf8srlz59c7n2q3fdw2i95i68";
> +  src = fetchFromGitHub {
> +    owner = "ib-controller";
> +    repo = "ib-controller";
> +    rev = version;
> +    sha256 = "17a8bcgg9z3b4y38k035hm2lgvhmf8srlz59c7n2q3f0w2i95i68";

I think he means changing the fetcher.

However fetchFromGitHub automatically unpacks the source, so it is related
