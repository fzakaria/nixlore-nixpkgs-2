From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jmusicbot: init at 0.3.3, nixos/jmusicbot: init
Date: Fri, 02 Apr 2021 19:49:53 +0000
Message-ID: <117847.rc606393003@nixpkgs.nixlore.dev>
In-Reply-To: <117847.rc602878396@nixpkgs.nixlore.dev>
References: <117847@nixpkgs.nixlore.dev> <117847.rc602878396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117847#discussion_r606393003
X-GitHub-Login: SuperSandro2000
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

I don't think it has a GUI at all. So the answer is no.
