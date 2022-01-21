From: "JosephLucas" <JosephLucas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] taler-exchange: 0.8.1 -> 0.8.5 and taler-merchant: 0.8.0 -> 0.8.3
Date: Fri, 21 Jan 2022 09:20:31 +0000
Message-ID: <140477.rc789485806@nixpkgs.nixlore.dev>
In-Reply-To: <140477.rc789239073@nixpkgs.nixlore.dev>
References: <140477@nixpkgs.nixlore.dev> <140477.rc789239073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140477#discussion_r789485806
X-GitHub-Login: JosephLucas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/taler/default.nix b/pkgs/applications/networking/taler/default.nix
> @@ -1,57 +1,104 @@
> [...]
> +      gettext
> +      texinfo # Fix 'makeinfo' is missing on your system.
>      ];
>      propagatedBuildInputs = [ gnunet' ];
> -    patches = [ ./exchange-fix-6665.patch ];
> +    configureFlags = [ "--with-gnunet=${gnunet'}" ];
> +    checkInputs = [ wget curl ];
> +    meta = with lib; {

done
