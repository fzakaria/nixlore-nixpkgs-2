From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: 1.1.6 -> 2.0.6
Date: Fri, 17 Jun 2022 20:33:07 +0000
Message-ID: <177819.rc900485805@nixpkgs.nixlore.dev>
In-Reply-To: <177819.rc900373335@nixpkgs.nixlore.dev>
References: <177819@nixpkgs.nixlore.dev> <177819.rc900373335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177819#discussion_r900485805
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vcv-rack/default.nix b/pkgs/applications/audio/vcv-rack/default.nix
> @@ -56,46 +112,96 @@ with lib; stdenv.mkDerivation rec {
> [...]
> 
>      mkdir -p $out/share/vcv-rack
> -    cp -r res Core.json template.vcv LICENSE* cacert.pem $out/share/vcv-rack
> +    cp -r res cacert.pem Core.json template.vcv LICENSE-GPLv3.txt $out/share/vcv-rack
> +    cp -r plugins/Fundamental/dist/Fundamental-*.vcvplugin $out/share/vcv-rack/Fundamental.vcvplugin
> 
>      # Override the default global resource file directory
>      wrapProgram $out/bin/Rack --add-flags "-s $out/share/vcv-rack"

I amended my commit. I had good luck building the derivation using this technique adapted from the bitwig Nix derivations:

```nix
  dontWrapGApps = true;
  postFixup = ''
    # Wrap gApp and override the default global resource file directory
    wrapProgram $out/bin/Rack \
        "''${gappsWrapperArgs[@]}" \
        --add-flags "-s $out/share/vcv-rack"
  '';
```
