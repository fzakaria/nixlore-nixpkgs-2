From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbc: init at 1.09.0 & 1.06-darwin-wip20160505
Date: Sun, 11 Sep 2022 16:24:15 +0000
Message-ID: <178442.rc967853907@nixpkgs.nixlore.dev>
In-Reply-To: <178442.patch.10e296561615@nixpkgs.nixlore.dev>
References: <178442@nixpkgs.nixlore.dev> <178442.patch.10e296561615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178442#discussion_r967853907
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fbc/default.nix b/pkgs/development/compilers/fbc/default.nix
> @@ -0,0 +1,165 @@
> [...]
> +
> +  doCheck = stdenv.buildPlatform == stdenv.hostPlatform;
> +
> +  checkTarget = lib.strings.concatStringsSep " " [
> +    "unit-tests"
> +    "warning-tests"
> +    "log-tests"
> +  ];

```suggestion
  checkTarget = "unit-tests warning-tests log-tests";
```
checkTarget is a string.
