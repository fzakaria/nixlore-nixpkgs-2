From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jmusicbot: init at 0.3.3, nixos/jmusicbot: init
Date: Sun, 28 Mar 2021 13:16:41 +0000
Message-ID: <117847.rc602878396@nixpkgs.nixlore.dev>
In-Reply-To: <117847.patch.3b5ce3144b1c@nixpkgs.nixlore.dev>
References: <117847@nixpkgs.nixlore.dev> <117847.patch.3b5ce3144b1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117847#discussion_r602878396
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jmusicbot/default.nix b/pkgs/applications/audio/jmusicbot/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    mkdir -p $out/lib
> +    cp $src $out/lib/JMusicBot
> +
> +    makeWrapper ${jre}/bin/java $out/bin/JMusicBot \
> +      --add-flags "-Xmx1G -Dnogui=true -jar $out/lib/JMusicBot"

Would anyone ever want to run this with a gui?
