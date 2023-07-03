From: "gaelreyrol" <gaelreyrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] slipstream: init at 1.9.1
Date: Mon, 03 Jul 2023 17:37:05 +0000
Message-ID: <237651.rc1251147846@nixpkgs.nixlore.dev>
In-Reply-To: <237651.rc1249662870@nixpkgs.nixlore.dev>
References: <237651@nixpkgs.nixlore.dev> <237651.rc1249662870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237651#discussion_r1251147846
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/slipstream/default.nix b/pkgs/tools/games/slipstream/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    makeWrapper ${wrapper} $out/bin/${pname} \
> +      --suffix PATH : ${lib.makeBinPath [ jdk ]} \
> +      --set jar_file "$out/share/java/modman.jar"
> +
> +    runHook postInstall
> +  '';
> +
> +  wrapper = ./wrapper.sh;

I do not feel comfortable with this as well, I would find it proper if excluded from the derivation attributes:
```nix
{
  let
    wrapper = ./wrapper.sh
  in mkDerivation {
    installPhase = ''
      makeWrapper ${wrapper} ...
    '';
  }
}
```
