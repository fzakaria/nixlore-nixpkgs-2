From: "ianmjones" <ianmjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wails: init at 2.0.0-beta.33
Date: Wed, 09 Mar 2022 09:01:35 +0000
Message-ID: <162947.rc822424616@nixpkgs.nixlore.dev>
In-Reply-To: <162947.rc822204567@nixpkgs.nixlore.dev>
References: <162947@nixpkgs.nixlore.dev> <162947.rc822204567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162947#discussion_r822424616
X-GitHub-Login: ianmjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wails/default.nix b/pkgs/development/tools/wails/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Build applications using Go + HTML + CSS + JS";
> +    homepage = "https://wails.io";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ianmjones ];
> +    platforms = platforms.all;
> +    broken = !stdenv.isLinux;

Hmm, if that's the case, do you think it would it be better if I just return to using `platforms = platforms.linux;` and remove the redundant and slightly misleading `broken` entry?
