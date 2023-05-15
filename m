From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-lock-converter: init at 0.0.2
Date: Mon, 15 May 2023 15:34:03 +0000
Message-ID: <231687.rc1194013838@nixpkgs.nixlore.dev>
In-Reply-To: <231687.patch.619d5776de57@nixpkgs.nixlore.dev>
References: <231687@nixpkgs.nixlore.dev> <231687.patch.619d5776de57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231687#discussion_r1194013838
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/yarn-lock-converter/default.nix b/pkgs/tools/package-management/yarn-lock-converter/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  source = lib.importJSON ./source.json;
> +in
> +buildNpmPackage rec {
> +  pname = "yarn-lock-converter";
> +  inherit (source) version;
> +
> +  src = fetchurl {
> +    url = "https://registry.npmjs.org/@vht/yarn-lock-converter/-/yarn-lock-converter-${version}.tgz";

We should add a fetcher for this.
