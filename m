From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.44.1 -> 0.45.1 and added aarch64 support
Date: Wed, 15 Sep 2021 16:51:53 +0000
Message-ID: <137703.rc709371635@nixpkgs.nixlore.dev>
In-Reply-To: <137703.rc709203498@nixpkgs.nixlore.dev>
References: <137703@nixpkgs.nixlore.dev> <137703.rc709203498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137703#discussion_r709371635
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/navidrome/default.nix b/pkgs/servers/misc/navidrome/default.nix
> @@ -1,20 +1,26 @@
> [...]
> +    sha256 = "sha256-Va0DSmemj8hsaywoP6WKo/x+QQzSNwHCpU4VWs5lpbI=";
> +  });
>  
>    nativeBuildInputs = [ makeWrapper ];
>  
>    unpackPhase = ''
> -     tar xvf $src navidrome
> +    tar xvf $src navidrome

I didn't know, however if I try using it with
```nix
unpackPhase = ''
    tar xvf $curSrc navidrome
'';
```
then it fails with  "unpacker appears to have produced no directories" . I think this is because the tarball contains directly the files, not a folder containing the files.
