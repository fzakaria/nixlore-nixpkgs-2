From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zsjed: init at 0.3
Date: Sat, 13 Feb 2021 02:20:37 +0000
Message-ID: <112959.rc575605899@nixpkgs.nixlore.dev>
In-Reply-To: <112959.patch.5c7ce3a67979@nixpkgs.nixlore.dev>
References: <112959@nixpkgs.nixlore.dev> <112959.patch.5c7ce3a67979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112959#discussion_r575605899
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zsjed/default.nix b/pkgs/tools/misc/zsjed/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  '';
> +
> +  postFixup = let
> +    runtimePath = lib.makeBinPath buildInputs;
> +  in
> +  ''
> +    sed -i "2 i export PATH=${runtimePath}:\$PATH" $out/bin/zsjed-mkls
> +  '';

```suggestion
  postFixup = ''
    sed -i "2 i export PATH=${lib.makeBinPath buildInputs}:\$PATH" $out/bin/zsjed-mkls
  '';
```
