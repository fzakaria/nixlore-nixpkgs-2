From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sun, 09 Jul 2023 15:11:47 +0000
Message-ID: <224881.rc1257499452@nixpkgs.nixlore.dev>
In-Reply-To: <224881@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1257499452
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pihole/default.nix b/pkgs/tools/networking/pihole/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +      substituteInPlace $scriptsDir/advanced/Scripts/gravity.sh \
> +        --replace 'PIHOLE_COMMAND="/usr/local/bin/''\${basename}"' PIHOLE_COMMAND=$out/bin/pihole
> +
> +      wrapProgram $out/bin/pihole \
> +        --prefix PATH : ${lib.makeBinPath inputs}
> +
> +      wrapProgram $scriptsDir/advanced/Scripts/gravity.sh \
> +        --prefix PATH : ${lib.makeBinPath inputs}

Why not use resholve?
