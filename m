From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discount: 2.2.7 -> 2.2.7b
Date: Tue, 17 May 2022 05:38:19 +0000
Message-ID: <173345.rc874386108@nixpkgs.nixlore.dev>
In-Reply-To: <173345.patch.7d85b91eba6b@nixpkgs.nixlore.dev>
References: <173345@nixpkgs.nixlore.dev> <173345.patch.7d85b91eba6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173345#discussion_r874386108
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/discount/default.nix b/pkgs/tools/text/discount/default.nix
> @@ -1,36 +1,33 @@
> [...]
>    ];
>  
>    enableParallelBuilding = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    make install.everything
> +    runHook postInstall

You can also try slightly shorter `installTargets = [ "install.everything" ]`
