From: "adamlwgriffiths" <adamlwgriffiths@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: init at 3.5.0
Date: Wed, 16 Sep 2020 11:41:19 +0000
Message-ID: <98030.rc489370791@nixpkgs.nixlore.dev>
In-Reply-To: <98030.rc489369921@nixpkgs.nixlore.dev>
References: <98030@nixpkgs.nixlore.dev> <98030.rc489369921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98030#discussion_r489370791
X-GitHub-Login: adamlwgriffiths
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/raylib/default.nix b/pkgs/development/libraries/raylib/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    "-DUSE_EXTERNAL_GLFW=ON"
> +    "-DSHARED=ON"
> +  ] ++ lib.optional includeEverything "-DINCLUDE_EVERYTHING=ON";
> +
> +  # disable -Werror=format-security until new version (>3.0.0) is released with this fix
> +  # https://github.com/raysan5/raylib/pull/1305
> +  hardeningDisable = [ "format" ];
> +

Ah, I was looking at this but wasn't sure if it worked for shared objects or just executables.
Fantastic, I'll try this out tomorrow!
