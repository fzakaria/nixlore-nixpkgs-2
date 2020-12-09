From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.5.0
Date: Wed, 09 Dec 2020 20:05:55 +0000
Message-ID: <97365.rc539609355@nixpkgs.nixlore.dev>
In-Reply-To: <97365.patch.ffcea2fdfbd6@nixpkgs.nixlore.dev>
References: <97365@nixpkgs.nixlore.dev> <97365.patch.ffcea2fdfbd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97365#discussion_r539609355
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/protege/default.nix b/pkgs/applications/science/logic/protege/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    extraEntries = ''
> +      StartupWMClass=${pname}
> +    '';
> +  };
> +
> +  # makeWrapper flags adapted from protege's run.sh script (see extracted sources)
> +  installPhase = ''
> +    mkdir -p $out/src

Please add proper `runHook preInstall` and `runHook postInstall`. Per https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md .
