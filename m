From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mongodb: init at 4.4.10, init at 5.0.3, refactor and update tests
Date: Mon, 22 Nov 2021 14:29:09 +0000
Message-ID: <146324.rc754329942@nixpkgs.nixlore.dev>
In-Reply-To: <146324.patch.1b73f5383c86@nixpkgs.nixlore.dev>
References: <146324@nixpkgs.nixlore.dev> <146324.patch.1b73f5383c86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146324#discussion_r754329942
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/v5_0.nix b/pkgs/servers/nosql/mongodb/v5_0.nix
> @@ -0,0 +1,18 @@
> [...]
> +
> +let
> +  buildMongoDB = callPackage ./mongodb.nix {
> +    inherit sasl;
> +    inherit boost;
> +    inherit Security;
> +    inherit CoreFoundation;
> +    inherit cctools;

```suggestion
    inherit sasl boost Security CoreFoundation cctools;
```
this could be simplified to this.
