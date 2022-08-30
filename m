From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmcbeans: init at 1.4.0
Date: Tue, 30 Aug 2022 19:31:23 +0000
Message-ID: <188890.rc958855786@nixpkgs.nixlore.dev>
In-Reply-To: <188890.patch.3196a6d37e74@nixpkgs.nixlore.dev>
References: <188890@nixpkgs.nixlore.dev> <188890.patch.3196a6d37e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188890#discussion_r958855786
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/tmcbeans/default.nix b/pkgs/applications/editors/tmcbeans/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  buildInputs = [ perl libicns imagemagick ];
> +
> +  meta = {
> +    description = "A customized version of the Netbeans IDE for Java, C, C++ and PHP with the Test My Code system installed";
> +    homepage = "https://www.mooc.fi";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ robbins ];
> +    platforms = lib.platforms.unix;

`unix` is the default. Since the source is binary, we also need to add this.
```suggestion
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
```
