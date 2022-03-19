From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cider: init at 1.3.1308
Date: Sat, 19 Mar 2022 00:56:58 +0000
Message-ID: <164066.rc830418930@nixpkgs.nixlore.dev>
In-Reply-To: <164066.patch.557c643ee63a@nixpkgs.nixlore.dev>
References: <164066@nixpkgs.nixlore.dev> <164066.patch.557c643ee63a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164066#discussion_r830418930
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cider/default.nix b/pkgs/applications/audio/cider/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchurl {
> +    url = "https://1308-429851205-gh.circle-artifacts.com/0/%7E/Cider/dist/artifacts/Cider-${version}.AppImage";
> +    sha256 = "1lbyvn1c8155p039qfzx7jwad7km073phkmrzjm0w3ahdpwz3wgi";
> +  };
> +
> +  extraInstallCommands =
> +    in ''
> +    let contents = appimageTools.extract { inherit src; };

```suggestion
  extraInstallCommands = let
    contents = appimageTools.extract { inherit src; };
  in ''
```
