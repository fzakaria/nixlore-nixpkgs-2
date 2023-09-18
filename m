From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rstudio 2023 09 0 463
Date: Mon, 18 Sep 2023 22:28:51 +0000
Message-ID: <252047.rc1329346114@nixpkgs.nixlore.dev>
In-Reply-To: <252047.patch.217d974d847c@nixpkgs.nixlore.dev>
References: <252047@nixpkgs.nixlore.dev> <252047.patch.217d974d847c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252047#discussion_r1329346114
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/do-not-install-pandoc.patch b/pkgs/applications/editors/rstudio/do-not-install-pandoc.patch
> @@ -1,13 +1,46 @@
> [...]
> + endif()
> + 
> +@@ -56,7 +52,7 @@
> + # - by default, we use quarto + quarto's bundled pandoc
> + # - if quarto is not enabled, use pandoc fallback
> + if(QUARTO_ENABLED)
> +-   set(RSTUDIO_DEPENDENCIES_PANDOC_DIR "${RSTUDIO_DEPENDENCIES_QUARTO_DIR}/bin/tools")
> ++   set(RSTUDIO_DEPENDENCIES_PANDOC_DIR "@pandoc@/bin/pandoc")

```suggestion
+   set(RSTUDIO_DEPENDENCIES_PANDOC_DIR "@pandoc@/bin")
```
