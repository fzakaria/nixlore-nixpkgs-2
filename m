From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mastodon,nixos/mastodon: init at 3.3.0
Date: Fri, 12 Feb 2021 13:55:41 +0000
Message-ID: <112898.rc575240830@nixpkgs.nixlore.dev>
In-Reply-To: <112898.rc575230768@nixpkgs.nixlore.dev>
References: <112898@nixpkgs.nixlore.dev> <112898.rc575230768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112898#discussion_r575240830
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/update.nix b/pkgs/servers/mastodon/update.nix
> @@ -0,0 +1,21 @@
> [...]
> +  name = "mastodon-update-script";
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ${./update.sh} $out/bin/update.sh
> +    patchShebangs $out/bin/update.sh
> +    wrapProgram $out/bin/update.sh --prefix PATH : ${lib.makeBinPath buildInputs}
> +  '';
> +  phases = [ "installPhase" ];

It doesn't matter, this is essentially a `runCommand`, it's just not using that abstraction.
