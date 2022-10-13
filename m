From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paho-mqtt-c: init at 1.3.11, paho-mqtt-cpp: init at 1.2.0
Date: Thu, 13 Oct 2022 17:30:06 +0000
Message-ID: <194375.rc994932367@nixpkgs.nixlore.dev>
In-Reply-To: <194375.rc994666901@nixpkgs.nixlore.dev>
References: <194375@nixpkgs.nixlore.dev> <194375.rc994666901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194375#discussion_r994932367
X-GitHub-Login: sikmir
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

It tries to dlopen 4 libraries:
https://github.com/eclipse/paho.mqtt.c/blob/7c0735a5f02052c275baddb4f01f1f4dabdfed20/src/MQTTVersion.c#L57
