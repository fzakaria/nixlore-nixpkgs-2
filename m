From: "klDen" <klDen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beyond-identity: init at 2.45.0-0
Date: Wed, 01 Dec 2021 20:18:29 +0000
Message-ID: <146068.rc760540042@nixpkgs.nixlore.dev>
In-Reply-To: <146068.rc759577191@nixpkgs.nixlore.dev>
References: <146068@nixpkgs.nixlore.dev> <146068.rc759577191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146068#discussion_r760540042
X-GitHub-Login: klDen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/beyond-identity/default.nix b/pkgs/tools/security/beyond-identity/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ klden ];
> +    platforms = [ "x86_64-linux" ];
> +  };
> +};
> +# /usr/bin/pkcheck is hardcoded in binary - we need FHS
> +in buildFHSUserEnv {
> +   inherit name;

Using `"${pname}-${version}"` here would put the executable name as `beyond-identity-2.45.0-0` instead of simply `beyond-identity`. I'll keep it as `name = pname` to keep the executable without the version.
