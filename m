From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rover: init at 0.1.10
Date: Tue, 21 Sep 2021 18:37:47 +0000
Message-ID: <135778.rc713320480@nixpkgs.nixlore.dev>
In-Reply-To: <135778.patch.d27aa5d17543@nixpkgs.nixlore.dev>
References: <135778@nixpkgs.nixlore.dev> <135778.patch.d27aa5d17543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135778#discussion_r713320480
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/rover/default.nix b/pkgs/development/web/rover/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  preBuildPhase = [
> +    ''
> +      mkdir -p crates/rover-client/.schema
> +      cat $apolloSchemaPath > crates/rover-client/.schema/schema.graphql
> +      echo ${etagId} > crates/rover-client/.schema/etag.id
> +    ''
> +  ];
> +  preBuildPhases = [ "preBuildPhase" ];

```suggestion
  preBuild = ''
    mkdir -p crates/rover-client/.schema
    cp $apolloSchemaPath crates/rover-client/.schema/schema.graphql
    echo ${etagId} > crates/rover-client/.schema/etag.id
  ''
```
