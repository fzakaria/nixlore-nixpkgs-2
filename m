From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-static-sites-client: init at 1.0.021731
Date: Fri, 02 Dec 2022 20:34:35 +0000
Message-ID: <204145.rc1038511387@nixpkgs.nixlore.dev>
In-Reply-To: <204145.rc1038471796@nixpkgs.nixlore.dev>
References: <204145@nixpkgs.nixlore.dev> <204145.rc1038471796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204145#discussion_r1038511387
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/azure-static-sites-client/default.nix b/pkgs/development/tools/azure-static-sites-client/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +  '';
> +
> +  # Create tests for all flavors
> +  passthru.tests = with lib; genAttrs (map (x: x.version) versions) (versionFlavor:
> +    azure-static-sites-client.override { inherit versionFlavor; }
> +  );
> +
> +  passthru.updateScript = ./update.sh;

Done.
