From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sun, 09 Jul 2023 23:25:53 +0000
Message-ID: <224881.rc1257566458@nixpkgs.nixlore.dev>
In-Reply-To: <224881.rc1257499452@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev> <224881.rc1257499452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1257566458
X-GitHub-Login: averyvigolo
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

Didn't know it existed, I'll take a look
