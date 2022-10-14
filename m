From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paho-mqtt-c: init at 1.3.11, paho-mqtt-cpp: init at 1.2.0
Date: Fri, 14 Oct 2022 20:23:43 +0000
Message-ID: <194375.rc996111858@nixpkgs.nixlore.dev>
In-Reply-To: <194375.rc994666901@nixpkgs.nixlore.dev>
References: <194375@nixpkgs.nixlore.dev> <194375.rc994666901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194375#discussion_r996111858
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/paho-mqtt-c/default.nix b/pkgs/development/libraries/paho-mqtt-c/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  cmakeFlags = [ "-DPAHO_WITH_SSL=TRUE" ];
> +
> +  postFixup = ''
> +    # for dlopen
> +    wrapProgram $out/bin/MQTTVersion \
> +      --prefix LD_LIBRARY_PATH : "$out/lib" \
> +      --prefix DYLD_LIBRARY_PATH : "$out/lib"

I would recommend to patch this because using *LD_LIBRARY_PATH has side effects and should only be used if there are no better ways.
