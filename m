From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] pkgs/tools/compression: cleanup of various packages
Date: Mon, 18 Jan 2021 18:52:57 +0000
Message-ID: <104849.rc559749040@nixpkgs.nixlore.dev>
In-Reply-To: <104849.patch.6f029002df6f@nixpkgs.nixlore.dev>
References: <104849@nixpkgs.nixlore.dev> <104849.patch.6f029002df6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104849#discussion_r559749040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/bsc/default.nix b/pkgs/tools/compression/bsc/default.nix
> @@ -1,26 +1,25 @@
> [...]
>    '';
>  
> -  preInstall = ''
> -    makeFlagsArray+=("PREFIX=$out")
> -  '';
> +  makeFlags = [ "PREFIX=$(out)" ];
>  
>    meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
