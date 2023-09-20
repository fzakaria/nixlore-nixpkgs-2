From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rstudio 2023 09 0 463
Date: Wed, 20 Sep 2023 19:55:26 +0000
Message-ID: <252047.rc1332108858@nixpkgs.nixlore.dev>
In-Reply-To: <252047.rc1328704107@nixpkgs.nixlore.dev>
References: <252047@nixpkgs.nixlore.dev> <252047.rc1328704107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252047#discussion_r1332108858
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -144,16 +151,20 @@ in
> [...]
> +      substituteInPlace src/cpp/session/CMakeLists.txt \
> +        --replace '@pandoc@' ${pandoc} \
> +        --replace '@quarto@' ${quarto}
> 
> -      sed '1i#include <set>' -i src/cpp/core/include/core/Thread.hpp
> +      substituteInPlace src/cpp/session/include/session/SessionConstants.hpp \
> +        --replace '@pandoc@' ${pandoc}/bin \
> +        --replace '@quarto@' ${quarto}/bin

Weird how it needs to be pandoc/bin but quarto without /bin. Not too consistent, but as long as it works...
