From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin-native: init at 1.5.31
Date: Wed, 29 Sep 2021 23:04:19 +0000
Message-ID: <138343.rc718942689@nixpkgs.nixlore.dev>
In-Reply-To: <138343.rc718906939@nixpkgs.nixlore.dev>
References: <138343@nixpkgs.nixlore.dev> <138343.rc718906939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138343#discussion_r718942689
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/kotlin/default.nix b/pkgs/development/compilers/kotlin/default.nix
> @@ -1,43 +1,100 @@
> [...]
> +    };
> +
> +    propagatedBuildInputs = [ jre ];
> +    nativeBuildInputs = [ makeWrapper unzip ];
> +
> +    installPhase = ''
> +      mkdir -p $out
> +      rm "bin/"*.bat

The suggested change of:

```
-      rm "bin/"*.bat
+      rm bin/*.bat
```

Is on unchanged code from the current HEAD of kotlin; I don't think it is appropriate to include extra unrelated to adding kotlin-native changes.
