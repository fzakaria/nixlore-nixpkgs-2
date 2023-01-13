From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simple-dlna-browser: Add new package
Date: Fri, 13 Jan 2023 13:53:10 +0000
Message-ID: <209769.rc1069485889@nixpkgs.nixlore.dev>
In-Reply-To: <209769.rc1069405779@nixpkgs.nixlore.dev>
References: <209769@nixpkgs.nixlore.dev> <209769.rc1069405779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209769#discussion_r1069485889
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/simple-dlna-browser/default.nix b/pkgs/tools/networking/simple-dlna-browser/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  installPhase = ''
> +    outputWrapper="$out/bin/simple-dlna-browser"
> +    outputWrapped="$out/bin/wrapped-simple-dlna-browser"
> +
> +    mkdir -p $out/bin
> +    cp sh/tools/simple-dlna-browser $outputWrapped
> +    makeWrapper $outputWrapped $outputWrapper \
> +      --prefix PATH : ${lib.makeBinPath buildInputs}

I just tried this, but got `error: undefined variable 'gnused'`. How does one access these packages without using `pkgs` ?
