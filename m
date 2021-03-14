From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] grakn: init at version 1.8.4
Date: Sun, 14 Mar 2021 18:16:29 +0000
Message-ID: <116334.rc593939998@nixpkgs.nixlore.dev>
In-Reply-To: <116334.patch.591718fc46c9@nixpkgs.nixlore.dev>
References: <116334@nixpkgs.nixlore.dev> <116334.patch.591718fc46c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116334#discussion_r593939998
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/grakn/grakn.nix b/pkgs/servers/grakn/grakn.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +    # picking the correct archive
> +
> +    src = if stdenv.hostPlatform.isWindows
> +            then windowsSrc
> +            else if stdenv.isDarwin 
> +                then macSrc
> +                else linuxSrc ;

```suggestion
    src = if stdenv.hostPlatform.isWindows then windowsSrc
      else if stdenv.isDarwin then macSrc
      else linuxSrc ;
```
