From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeium: init at 1.2.104
Date: Sat, 14 Oct 2023 12:09:14 +0000
Message-ID: <261029.rc1359347873@nixpkgs.nixlore.dev>
In-Reply-To: <261029@nixpkgs.nixlore.dev>
References: <261029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261029#discussion_r1359347873
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/codeium/default.nix b/pkgs/development/tools/codeium/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    x86_64-darwin = "sha256-WjvC3pt8Gd4q+BzrOhyGeYwZIbv2m5O3pSXe1N7Najw=";
> +    aarch64-darwin = "sha256-IRm5m/Jaf4pmAzx+MXwmHLejo6Gv2OL56R1IEr/NlZU=";
> +  }.${system} or throwSystem;
> +
> +  bin = "$out/bin/codeium_language_server";
> +
> +in
> +stdenv.mkDerivation rec {

or you can use the recent 
```
stdenv.mkDerivation (oa: {
...
  src = fetchurl {
    name = "${oa.pname}-${oa.version}.gz";
}
...
}```
pattern to avoid `rec`
