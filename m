From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rover: init at 0.1.10
Date: Mon, 01 Nov 2021 11:53:58 +0000
Message-ID: <135778.rc740155322@nixpkgs.nixlore.dev>
In-Reply-To: <135778.rc713321928@nixpkgs.nixlore.dev>
References: <135778@nixpkgs.nixlore.dev> <135778.rc713321928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135778#discussion_r740155322
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/rover/default.nix b/pkgs/development/web/rover/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +, stdenv
> +}:
> +
> +let
> +  # The build fetches this dynamically from https://graphql.api.apollographql.com/api/schema
> +  apolloSchema = builtins.readFile ./schema.graphql;
> +  # The build fetches this from the headers of https://graphql.api.apollographql.com/api/schema
> +  etagId = builtins.readFile ./etag.id;

The problem is that the upstream file changes dynamically, I could throw it on ipfs or something if that's better!
