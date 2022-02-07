From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polypane: init at 10.0.1
Date: Mon, 07 Feb 2022 00:43:51 +0000
Message-ID: <158159.rc800258219@nixpkgs.nixlore.dev>
In-Reply-To: <158159.patch.832175049e3e@nixpkgs.nixlore.dev>
References: <158159@nixpkgs.nixlore.dev> <158159.patch.832175049e3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158159#discussion_r800258219
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/polypane/default.nix b/pkgs/applications/networking/browsers/polypane/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +in appimageTools.wrapType2 {
> +  inherit pname src version;
> +
> +  multiPkgs = null;
> +  extraPkgs = pkgs: appimageTools.defaultFhsEnvArgs.multiPkgs pkgs ++ [ pkgs.bash ];
> +
> +  extraInstallCommands = ''
> +    ln -s $out/bin/${name} $out/bin/${pname}

```suggestion
    ln -s $out/bin/${pname}-${version} $out/bin/${pname}
```
