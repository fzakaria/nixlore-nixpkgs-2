From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uwufetch: init at 1.7
Date: Mon, 18 Oct 2021 19:27:12 +0000
Message-ID: <142123.rc731249508@nixpkgs.nixlore.dev>
In-Reply-To: <142123.patch.a2cd9adfe700@nixpkgs.nixlore.dev>
References: <142123@nixpkgs.nixlore.dev> <142123.patch.a2cd9adfe700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142123#discussion_r731249508
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/uwufetch/default.nix b/pkgs/tools/misc/uwufetch/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  postInstall = ''
> +    mv $out/usr/* -t $out
> +    rmdir $out/usr
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/uwufetch --prefix PATH ":" ${viu}/bin

```suggestion
    wrapProgram $out/bin/uwufetch \
    	--prefix PATH ":" ${lib.makeBinPath [ viu ]}
```
