From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maltego: init at 4.3.0
Date: Wed, 17 Aug 2022 22:07:04 +0000
Message-ID: <185046.rc948473866@nixpkgs.nixlore.dev>
In-Reply-To: <185046.patch.c3116960afee@nixpkgs.nixlore.dev>
References: <185046@nixpkgs.nixlore.dev> <185046.patch.c3116960afee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185046#discussion_r948473866
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/maltego/default.nix b/pkgs/tools/security/maltego/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    makeWrapper $out/share/maltego/bin/maltego $out/bin/maltego \
> +      --chdir $out/share/maltego/bin \
> +      --prefix PATH : "${lib.makeBinPath [ jre ]}"
> +  '';

This could be in `installPhase`, right?
