From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cisco-packet-tracer: init at 7.3.1 and 8.0.1
Date: Mon, 04 Oct 2021 00:47:58 +0000
Message-ID: <135789.rc720973733@nixpkgs.nixlore.dev>
In-Reply-To: <135789.rc718315330@nixpkgs.nixlore.dev>
References: <135789@nixpkgs.nixlore.dev> <135789.rc718315330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135789#discussion_r720973733
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cisco-packet-tracer/7.nix b/pkgs/applications/networking/cisco-packet-tracer/7.nix
> @@ -0,0 +1,91 @@
> [...]
> +    installPhase = ''
> +      dpkg-deb -x $src $out
> +      makeWrapper "$out/opt/pt/bin/PacketTracer7" "$out/bin/packettracer7" \
> +          --prefix LD_LIBRARY_PATH : "$out/opt/pt/bin"
> +    '';
> +  };
> +
> +  desktopItem = makeDesktopItem {

This is by purpose, doing it otherwise make it unable to have both versions installed in parallel

Both desktop files reference a packettracer binary, I've used packettracer{7,8} to solve this question.
