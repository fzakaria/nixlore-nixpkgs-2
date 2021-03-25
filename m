From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caprine-bin: init at 2.55.2
Date: Thu, 25 Mar 2021 13:37:01 +0000
Message-ID: <108400.rc601491417@nixpkgs.nixlore.dev>
In-Reply-To: <108400.rc597207041@nixpkgs.nixlore.dev>
References: <108400@nixpkgs.nixlore.dev> <108400.rc597207041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108400#discussion_r601491417
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/caprine-bin/appimage.nix b/pkgs/applications/networking/instant-messengers/caprine-bin/appimage.nix
> @@ -0,0 +1,46 @@
> [...]
> +    substituteInPlace $out/share/applications/${nameExecutable}.desktop \
> +        --replace AppRun ${nameExecutable}
> +  '';
> +
> +  meta.platforms = with lib.platforms;
> +    (lib.lists.intersectLists x86_64 (
> +      linux ++ freebsd ++ netbsd ++ openbsd
> +    ));

It should be
```Nix
  meta.platforms = with lib.platforms; [ "x86_64-linux" ];
```

Thank you for the suggestions!
