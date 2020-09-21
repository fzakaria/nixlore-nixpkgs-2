From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] f3: clean-ups and compile on darwin
Date: Mon, 21 Sep 2020 06:52:38 +0000
Message-ID: <98365.rc491823797@nixpkgs.nixlore.dev>
In-Reply-To: <98365.patch.ec9ec3337581@nixpkgs.nixlore.dev>
References: <98365@nixpkgs.nixlore.dev> <98365.patch.ec9ec3337581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98365#discussion_r491823797
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/f3/default.nix b/pkgs/tools/filesystems/f3/default.nix
> @@ -1,38 +1,54 @@
> [...]
> -  meta = {
> +  meta = with lib; {
>      description = "Fight Flash Fraud";
>      homepage = "http://oss.digirati.com.br/f3/";
> -    license = stdenv.lib.licenses.gpl2;
> -    platforms = stdenv.lib.platforms.linux;
> -    maintainers = with stdenv.lib.maintainers; [ makefu ];
> +    license = licenses.gpl2;

`gpl3` is unclear, use `gpl3Plus` or `gpl3Only`. See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.
