From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libadwaita: 1.0.0-alpha.2 -> 1.0.0.alpha.3
Date: Tue, 12 Oct 2021 22:43:55 +0000
Message-ID: <141299.rc727562819@nixpkgs.nixlore.dev>
In-Reply-To: <141299.rc727445838@nixpkgs.nixlore.dev>
References: <141299@nixpkgs.nixlore.dev> <141299.rc727445838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141299#discussion_r727562819
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mousai/default.nix b/pkgs/applications/audio/mousai/default.nix
> @@ -13,22 +14,30 @@
> [...]
> +    sha256 = "sha256-nCbFVFg+nVF8BOBfdzQVgdTRXR5UF18PJFC266yTFwg=";
>    };
>  
> +  patches = [
> +    (substituteAll {
> +      src = ./paths.patch;
> +      pactl = "${lib.getBin pulseaudio}/bin/pactl";
> +    })

I like things to break more loudly.
