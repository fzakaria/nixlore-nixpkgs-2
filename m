From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rstudio 2023 09 0 463
Date: Mon, 18 Sep 2023 13:12:39 +0000
Message-ID: <252047.rc1328704107@nixpkgs.nixlore.dev>
In-Reply-To: <252047.patch.217d974d847c@nixpkgs.nixlore.dev>
References: <252047@nixpkgs.nixlore.dev> <252047.patch.217d974d847c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252047#discussion_r1328704107
X-GitHub-Login: jbedo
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

```suggestion
        --replace '@quarto@' ${quarto}
```
resolves the missing quarto problem without a wrapper for me.
