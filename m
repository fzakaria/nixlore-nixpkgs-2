From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rover: init at 0.1.10
Date: Fri, 12 Nov 2021 11:50:48 +0000
Message-ID: <135778.rc748209479@nixpkgs.nixlore.dev>
In-Reply-To: <135778.rc743687677@nixpkgs.nixlore.dev>
References: <135778@nixpkgs.nixlore.dev> <135778.rc743687677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135778#discussion_r748209479
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/rover/default.nix b/pkgs/development/web/rover/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +}:
> +
> +let
> +  # The build fetches this dynamically from https://graphql.api.apollographql.com/api/schema
> +  apolloSchema = builtins.readFile ./schema.graphql;
> +  # The build fetches this from the headers of https://graphql.api.apollographql.com/api/schema
> +  etagId = "a7252784c3d195f1ffec315fb8b1481cfba06c7943fe9020ab8df2aafd4d479e";
> +  inherit (darwin.apple_sdk.frameworks) Security;

ah yah makes sense :sweat_smile: done in d27aa5d1754384715f269af0613e957ecfeedcd0
