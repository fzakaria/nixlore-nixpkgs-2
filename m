From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] directx-shader-compiler: init at 1.5.2010
Date: Fri, 20 Nov 2020 13:01:58 +0000
Message-ID: <104377.rc527676063@nixpkgs.nixlore.dev>
In-Reply-To: <104377.rc527672329@nixpkgs.nixlore.dev>
References: <104377@nixpkgs.nixlore.dev> <104377.rc527672329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104377#discussion_r527676063
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/directx-shader-compiler/default.nix b/pkgs/tools/graphics/directx-shader-compiler/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [ cmake git python3 ];
> +
> +  configurePhase = ''
> +    # Requires some additional flags to cmake from a file in the repo
> +    additionalCMakeFlags=$(< utils/cmake-predefined-config-params)

Don't think so, unless one uses IFD or just replicates the contents of that file.
