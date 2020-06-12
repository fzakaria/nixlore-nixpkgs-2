From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] micropro: init at 0.4
Date: Fri, 12 Jun 2020 07:39:38 +0000
Message-ID: <89689.rc439258541@nixpkgs.nixlore.dev>
In-Reply-To: <89689.patch.e46c68fd0e31@nixpkgs.nixlore.dev>
References: <89689@nixpkgs.nixlore.dev> <89689.patch.e46c68fd0e31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89689#discussion_r439258541
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/minipro/unstable.nix b/pkgs/development/tools/minipro/unstable.nix
> @@ -0,0 +1,49 @@
> [...]
> +    installShellCompletion --bash ./bash_completion.d/minipro
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "An open source program for controlling the MiniPRO TL866xx series of chip programmers";
> +    homepage = "https://gitlab.com/DavidGriffith/minipro";
> +    maintainers = with maintainers; [ kalium ];
> +    license = stdenv.lib.licenses.gpl3;

Since you're already doing `with stdenv.lib;`, you don't need to mention that here.
```suggestion 
    license = licenses.gpl3;
```
