From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.43.0 -> 1.47.0
Date: Mon, 07 Mar 2022 18:25:08 +0000
Message-ID: <162093.rc820983727@nixpkgs.nixlore.dev>
In-Reply-To: <162093.rc820897493@nixpkgs.nixlore.dev>
References: <162093@nixpkgs.nixlore.dev> <162093.rc820897493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162093#discussion_r820983727
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nghttp2/default.nix b/pkgs/development/libraries/nghttp2/default.nix
> @@ -1,82 +1,102 @@
> [...]
> +  doCheck = enableTests;
> +  checkInputs = lib.optionals (enableTests) [ cunit tzdata ];
> +  preCheck = lib.optionalString (enableTests) ''
> +    export TZDIR=${tzdata}/share/zoneinfo
> +  '';
>  
> -  preInstall = optionalString enablePython ''
> +  preInstall = lib.optionalString (enablePython) ''

It's my _personal preference_ to consistently surround the condition being tested with parentheses.
I find it helps readability.
