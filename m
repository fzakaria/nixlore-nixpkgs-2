From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flare-floss: 1.7.0 -> 2.0.0
Date: Fri, 29 Jul 2022 18:13:38 +0000
Message-ID: <182814.rc933511892@nixpkgs.nixlore.dev>
In-Reply-To: <182814.patch.ec0058d69ead@nixpkgs.nixlore.dev>
References: <182814@nixpkgs.nixlore.dev> <182814.patch.ec0058d69ead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182814#discussion_r933511892
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/flare-floss/default.nix b/pkgs/tools/security/flare-floss/default.nix
> @@ -1,45 +1,110 @@
> [...]
>  
> -  propagatedBuildInputs = with python3.pkgs; [
> -    pyyaml
> -    simplejson
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +        --replace "halo==0.0.31" "halo" \
> +        --replace "pydantic==1.9.1" "pydantic" \

Also just replace all == with >=
