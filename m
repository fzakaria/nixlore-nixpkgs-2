From: "unhammer" <unhammer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.dockerTools: missing /tmp
Date: Tue, 04 Nov 2025 14:44:29 +0000
Message-ID: <257172.c3486352268@nixpkgs.nixlore.dev>
In-Reply-To: <257172@nixpkgs.nixlore.dev>
References: <257172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257172#issuecomment-3486352268
X-GitHub-Login: unhammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> let
>   tmp = pkgs.runCommand "tmp" { } ''
>     mkdir $out
>     mkdir -m 1777 $out/tmp
>   '';
> in
> dockerTools.buildLayeredImage {
>   contents = [
>     tmp
>   ];
> }
> ```

when I try, the dir is created, but the permissions don't hold (I get `drwxr-xr-x`). But this works:
```
  extraCommands = ''
     mkdir -m 1777 tmp
   '';
```

(I don't know how to do that with plain `buildImage` instead of `buildLayeredImage` though)
