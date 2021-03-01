From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] elk: 7.5.1 -> 7.11.1
Date: Mon, 01 Mar 2021 07:40:42 +0000
Message-ID: <114456.rc584498253@nixpkgs.nixlore.dev>
In-Reply-To: <114456.rc583788437@nixpkgs.nixlore.dev>
References: <114456@nixpkgs.nixlore.dev> <114456.rc583788437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114456#discussion_r584498253
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/elasticsearch/7.x.nix b/pkgs/servers/search/elasticsearch/7.x.nix
> @@ -46,38 +41,43 @@ stdenv.mkDerivation (rec {
> [...]
>  
>      wrapProgram $out/bin/elasticsearch-plugin --set JAVA_HOME "${jre_headless}"
>    '';
>  
> -  passthru = { inherit enableUnfree; };
> +  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    for exe in $(find $out/modules/x-pack-ml/platform/${plat}-${arch}/bin -executable -type f); do
> +      echo "patching $exe..."

I don't see what this `postFixup` hook is doing that `autoPatchelfHook` doesn't, so I'm now removing it.
