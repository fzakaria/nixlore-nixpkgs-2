From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wiki-tui: 0.3.4 -> 0.4.1, fix build on darwin
Date: Fri, 05 Nov 2021 20:20:21 +0000
Message-ID: <144789.rc743954777@nixpkgs.nixlore.dev>
In-Reply-To: <144789.patch.8c220df79472@nixpkgs.nixlore.dev>
References: <144789@nixpkgs.nixlore.dev> <144789.patch.8c220df79472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144789#discussion_r743954777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/wiki-tui/default.nix b/pkgs/misc/wiki-tui/default.nix
> @@ -1,19 +1,25 @@
> [...]
>    nativeBuildInputs = [ pkg-config ];
>  
> -  cargoSha256 = "sha256-PIt592nGtNEREQMukqRl/6KSJ/P32fWucHEMyOOc7BA=";
> +  cargoSha256 = "sha256-dD8iC/b6KwElmq0RNdnHHC/jMWh7Q0/kMM+/zityHqQ=";
> +
> +  passthru.updateScript = nix-update-script {
> +    attrPath = pname;
> +  };

This can also be done with nix-update which does not require any changes to the package.
