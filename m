From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npush: init at 0.7
Date: Tue, 18 Jan 2022 17:57:44 +0000
Message-ID: <155501.rc787016795@nixpkgs.nixlore.dev>
In-Reply-To: <155501.patch.78c338cb1006@nixpkgs.nixlore.dev>
References: <155501@nixpkgs.nixlore.dev> <155501.patch.78c338cb1006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155501#discussion_r787016795
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/npush/default.nix b/pkgs/games/npush/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    mkdir -p $out/share/${pname}/levels
> +    mkdir -p $doc/share/doc/${pname}
> +    cp npush $out/bin/
> +    cp levels/* $out/share/${pname}/levels

Substituting pname only makes the code harder to read, and doesn't really have any benefit
