From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoflow: 2018-08-28 -> 2020-08-28
Date: Wed, 25 Nov 2020 15:40:21 +0000
Message-ID: <104900.rc530466290@nixpkgs.nixlore.dev>
In-Reply-To: <104900.rc530465352@nixpkgs.nixlore.dev>
References: <104900@nixpkgs.nixlore.dev> <104900.rc530465352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104900#discussion_r530466290
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/photoflow/default.nix b/pkgs/applications/graphics/photoflow/default.nix
> @@ -1,42 +1,79 @@
> [...]
> +    openexr
>      pcre
>      pugixml
> +    vips
> +  ];
> +
> +  configureFlags = [
> +    "--${if stdenv.hostPlatform.sse3Support   then "enable" else "disable"}-sse3"

Will update in a bit, still waiting to see if this fixes the aarch64 build, otherwise I'll just remove it and mark aarch64 as a `badPlatform`
