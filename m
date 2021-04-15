From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.ds: init at 1.3.0
Date: Thu, 15 Apr 2021 01:46:21 +0000
Message-ID: <119489.rc613701368@nixpkgs.nixlore.dev>
In-Reply-To: <119489.patch.68d629d82922@nixpkgs.nixlore.dev>
References: <119489@nixpkgs.nixlore.dev> <119489.patch.68d629d82922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119489#discussion_r613701368
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/ds/default.nix b/pkgs/development/php-packages/ds/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  buildInputs = [
> +    pcre2
> +  ];
> +
> +  internalDeps = with php.extensions; [
> +    json
> +  ];

```suggestion
  internalDeps = lib.optionals (lib.versionOlder php.version "8.0") [ php.extensions.json ];
```
