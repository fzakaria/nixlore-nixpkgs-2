From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: init at 4.0.3
Date: Sun, 02 Jan 2022 13:43:48 +0000
Message-ID: <152733.rc777212484@nixpkgs.nixlore.dev>
In-Reply-To: <152733.patch.073e7d59f48f@nixpkgs.nixlore.dev>
References: <152733@nixpkgs.nixlore.dev> <152733.patch.073e7d59f48f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152733#discussion_r777212484
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundconverter/default.nix b/pkgs/applications/audio/soundconverter/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +      "for encoder in ['fdkaacenc', 'faac', 'avenc_aac']:" \
> +      "for encoder in ['fdkaacenc', 'avenc_aac']:"
> +  '';
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    xvfb-run python tests/test.py
> +  '';

Missing `runHook postCheck`.
