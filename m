From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timeshift: init at 22.06.1
Date: Tue, 09 Nov 2021 14:40:20 +0000
Message-ID: <126481.rc745680740@nixpkgs.nixlore.dev>
In-Reply-To: <126481.rc745651235@nixpkgs.nixlore.dev>
References: <126481@nixpkgs.nixlore.dev> <126481.rc745651235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126481#discussion_r745680740
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/timeshift/wrapper.nix b/pkgs/applications/backup/timeshift/wrapper.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  ## Wrappable `lndir "${timeshift-wrapped}" "$out"`
> +  ## with "$out/nix-support" removed
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out
> +    (

Maybe I used to do `cd` here before. I'll remove that.
