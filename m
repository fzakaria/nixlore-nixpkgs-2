From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: create new package
Date: Tue, 03 May 2022 12:46:29 +0000
Message-ID: <167249.rc863736328@nixpkgs.nixlore.dev>
In-Reply-To: <167249.rc859859200@nixpkgs.nixlore.dev>
References: <167249@nixpkgs.nixlore.dev> <167249.rc859859200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167249#discussion_r863736328
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/whoogle-search/default.nix b/pkgs/applications/networking/whoogle-search/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    hash = "sha256-jn5Plm0yps3yww9Uj3Z77HejuAEMhw1/MqJpCcn7Vv8=";
> +  };
> +
> +  postPatch = ''
> +    # Remove the version pinning
> +    sed -i 's/[><=]=[0-9.]*//' requirements.txt
> +
> +    # Remove dev packages and packages installed by dependencies

I have added all the requirements from `setup.cfg`: https://github.com/benbusby/whoogle-search/blob/main/setup.cfg#L19=
