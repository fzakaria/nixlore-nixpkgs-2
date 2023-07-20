From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire-screenaudio: init at 0.3.2
Date: Thu, 20 Jul 2023 22:17:27 +0000
Message-ID: <244538.rc1270015249@nixpkgs.nixlore.dev>
In-Reply-To: <244538.patch.3c5b0404ed7c@nixpkgs.nixlore.dev>
References: <244538@nixpkgs.nixlore.dev> <244538.patch.3c5b0404ed7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244538#discussion_r1270015249
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pipewire-screenaudio/default.nix b/pkgs/applications/misc/pipewire-screenaudio/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    install -Dm755 native/connector/virtmic.sh $out/lib/connector/virtmic.sh
> +
> +    # Firefox manifest
> +    sed -i "s|/usr/lib/pipewire-screenaudio|$out/lib|g" native/native-messaging-hosts/firefox.json
> +    install -Dm644 native/native-messaging-hosts/firefox.json $out/lib/mozilla/native-messaging-hosts/com.icedborn.pipewirescreenaudioconnector.json
> +
> +    runHook postInstall
> +  '';

Can you check all these inside `postInstall` instead?
