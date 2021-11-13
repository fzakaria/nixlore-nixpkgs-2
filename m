From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rover: init at 0.1.10
Date: Sat, 13 Nov 2021 18:48:45 +0000
Message-ID: <135778.rc748753046@nixpkgs.nixlore.dev>
In-Reply-To: <135778.patch.d27aa5d17543@nixpkgs.nixlore.dev>
References: <135778@nixpkgs.nixlore.dev> <135778.patch.d27aa5d17543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135778#discussion_r748753046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/rover/default.nix b/pkgs/development/web/rover/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  preBuild = ''
> +    mkdir -p crates/rover-client/.schema
> +    cp $apolloSchemaPath crates/rover-client/.schema/schema.graphql
> +    echo ${etagId} > crates/rover-client/.schema/etag.id
> +  '';
> +  inherit apolloSchema;
> +  passAsFile = [ "apolloSchema" ];
> +  patches = [ ./patches/disable-dynamic-schema-fetching.patch ];

```suggestion
  patches = [ ./disable-dynamic-schema-fetching.patch ];
```
Normally we would do it like this.
