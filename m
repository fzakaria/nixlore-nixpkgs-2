From: "robbins" <robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmcbeans: init at 1.4.0
Date: Wed, 31 Aug 2022 06:32:49 +0000
Message-ID: <188890.rc959205853@nixpkgs.nixlore.dev>
In-Reply-To: <188890.rc958862870@nixpkgs.nixlore.dev>
References: <188890@nixpkgs.nixlore.dev> <188890.rc958862870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188890#discussion_r959205853
X-GitHub-Login: robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/tmcbeans/default.nix b/pkgs/applications/editors/tmcbeans/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  src = fetchurl {
> +    url = "https://download.mooc.fi/tmcbeans/installers/tmcbeans_${version}.zip";
> +    hash = "sha512-kugZ7DAarbKK8RvOx7VYIpCwNhm3QVBlvqy+R7oeDDTT0LeDtHsWNIpIQSgT7t9MExfG1X9bqCqspJwYQxUG5g==";
> +  };
> +
> +  buildCommand = ''
> +    # Unpack and perform some path patching.
> +    unzip $src

After some decent troubleshooting, I just learned that buildCommand stops the rest of the phases from being run, including unpackPhase, so I split it into the regular phases. Not sure if everything is in the right phase though.
