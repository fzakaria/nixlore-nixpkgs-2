From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/yggdrasil: add extraArgs option
Date: Tue, 26 Sep 2023 18:29:43 +0000
Message-ID: <257415.rc1337625798@nixpkgs.nixlore.dev>
In-Reply-To: <257415.rc1337018276@nixpkgs.nixlore.dev>
References: <257415@nixpkgs.nixlore.dev> <257415.rc1337018276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257415#discussion_r1337625798
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/yggdrasil.nix b/nixos/modules/services/networking/yggdrasil.nix
> @@ -181,7 +188,7 @@ in
>              "${binYggdrasil} -genconf") + " > /run/yggdrasil/yggdrasil.conf"}
>  
>            # start yggdrasil
> -          ${binYggdrasil} -useconffile /run/yggdrasil/yggdrasil.conf
> +          ${binYggdrasil} -useconffile /run/yggdrasil/yggdrasil.conf ${toString cfg.extraArgs}

Yes. That will also handle spaces and other stuff inside arguments.
