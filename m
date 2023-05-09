From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] insync: 3.3.5.40925 -> 3.8.5.50499
Date: Tue, 09 May 2023 11:26:05 +0000
Message-ID: <205954.rc1188517197@nixpkgs.nixlore.dev>
In-Reply-To: <205954.patch.11b967964222@nixpkgs.nixlore.dev>
References: <205954@nixpkgs.nixlore.dev> <205954.patch.11b967964222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205954#discussion_r1188517197
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/insync/default.nix b/pkgs/applications/networking/insync/default.nix
> @@ -38,8 +30,85 @@ stdenv.mkDerivation rec {
> [...]
> +  ];
> +
> +  runScript = writeShellScript "insync-wrapper.sh" ''
> +    export QT_STYLE_OVERRIDE=Fusion
> +    exec "${insync-pkg.outPath}/lib/insync/insync" "$@"
> +  '';
> +  # "insync start" command starts a daemon.
> +  dieWithParent = false;

```suggestion
in buildFHSEnv {
  name = "${pname}-${version}";
  inherit pname version;
  
  # for including insync's xdg data dirs
  extraOutputsToInstall = [ "share" ];

  targetPkgs = pkgs: [
    insync-pkg
  ];

  multiPkgs = pkgs: with pkgs; [
    libudev0-shim
  ];

  runScript = writeShellScript "insync-wrapper.sh" ''
    export QT_STYLE_OVERRIDE=Fusion
    exec "${insync-pkg.outPath}/lib/insync/insync" "$@"
  '';

  # "insync start" command starts a daemon.
  dieWithParent = false;
  
  inherit meta;
```
Do we really must enforce the qt style?
Do we need to use multiPkgs aka 32 and 64 bit?
