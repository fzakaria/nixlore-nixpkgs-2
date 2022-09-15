From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zbctl: init at 8.0.6
Date: Thu, 15 Sep 2022 00:47:22 +0000
Message-ID: <190114.rc971415741@nixpkgs.nixlore.dev>
In-Reply-To: <190114.patch.de5fe798a8c5@nixpkgs.nixlore.dev>
References: <190114@nixpkgs.nixlore.dev> <190114.patch.de5fe798a8c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190114#discussion_r971415741
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/zbctl/default.nix b/pkgs/tools/admin/zbctl/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp $src $out/bin/zbctl
> +    chmod +x $out/bin/zbctl
> +    runHook postInstall
> +  '';
> +
> +  src = if stdenvNoCC.hostPlatform.system == "x86_64-darwin" then fetchurl {

The standard order of the attributes is something like this:

```
stdenvNoCC.mkDerivation rec {
  pname
  version

  src

  (variables influencing the build such as dontUnpack)

  (phases such as installPhase)

  meta
}
```
You should use that here as well for consistency.
