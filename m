From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cider: init at 1.3.1308
Date: Tue, 15 Mar 2022 16:15:50 +0000
Message-ID: <164066.rc827164634@nixpkgs.nixlore.dev>
In-Reply-To: <164066.patch.557c643ee63a@nixpkgs.nixlore.dev>
References: <164066@nixpkgs.nixlore.dev> <164066.patch.557c643ee63a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164066#discussion_r827164634
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cider/default.nix b/pkgs/applications/audio/cider/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +      "https://1308-429851205-gh.circle-artifacts.com/0/%7E/Cider/dist/artifacts/Cider-${version}.AppImage";
> +    sha256 = "1lbyvn1c8155p039qfzx7jwad7km073phkmrzjm0w3ahdpwz3wgi";
> +  };
> +
> +  extraInstallCommands =
> +    let contents = appimageTools.extract { inherit name src; };
> +    in ''
> +      mv $out/bin/${name} $out/bin/${pname}

```suggestion
      mv $out/bin/${pname}-${version} $out/bin/${pname}
```
