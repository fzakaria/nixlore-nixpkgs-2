From: "MrTarantoga" <MrTarantoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RStudio: 2022.02.3+492 -> 2022.07.1.+554
Date: Fri, 09 Sep 2022 13:22:55 +0000
Message-ID: <185154.rc967067199@nixpkgs.nixlore.dev>
In-Reply-To: <185154.rc967044501@nixpkgs.nixlore.dev>
References: <185154@nixpkgs.nixlore.dev> <185154.rc967044501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185154#discussion_r967067199
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/remove-quarto-from-generator.patch b/pkgs/applications/editors/rstudio/remove-quarto-from-generator.patch
> @@ -0,0 +1,29 @@
> +--- a/src/cpp/session/CMakeLists.txt
> ++++ b/src/cpp/session/CMakeLists.txt
> +@@ -45,8 +45,6 @@
> + 
> +    if(EXISTS "${RSTUDIO_TOOLS_ROOT}/quarto")
> +       set(RSTUDIO_DEPENDENCIES_QUARTO_DIR "${RSTUDIO_TOOLS_ROOT}/quarto")

NixOS does currently not use quarto. The else branch mean, that the quarto source is available in some way, which is wrong. Also quarto is not a hard dependency, it can be deactivated through the compile process.

I think this code implies a hard dependency, which is wrong. Quarto is not mandatory for the usage of rstudio.
