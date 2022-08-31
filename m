From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmcbeans: init at 1.4.0
Date: Wed, 31 Aug 2022 19:01:51 +0000
Message-ID: <188890.rc959930403@nixpkgs.nixlore.dev>
In-Reply-To: <188890.patch.3196a6d37e74@nixpkgs.nixlore.dev>
References: <188890@nixpkgs.nixlore.dev> <188890.patch.3196a6d37e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188890#discussion_r959930403
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/tmcbeans/default.nix b/pkgs/applications/editors/tmcbeans/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  src = fetchurl {
> +    url = "https://download.mooc.fi/tmcbeans/installers/tmcbeans_${version}.zip";
> +    hash = "sha512-kugZ7DAarbKK8RvOx7VYIpCwNhm3QVBlvqy+R7oeDDTT0LeDtHsWNIpIQSgT7t9MExfG1X9bqCqspJwYQxUG5g==";
> +  };
> +
> +  patchPhase = ''
> +    # Perform some path patching.
> +    patchShebangs .

IIRC, this is done automatically, at least for stuff in `/bin`. I could be wrong, though. Could you please recheck that? 

A nitpick: it's better to have this in `postFixup` since it fixes the actual output and not a build script.
