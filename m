From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Fri, 13 Oct 2023 11:18:21 +0000
Message-ID: <260006.rc1358128037@nixpkgs.nixlore.dev>
In-Reply-To: <260006.rc1358085699@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev> <260006.rc1358085699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#discussion_r1358128037
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -1,885 +1,659 @@
> [...]
> +    (mkRenamedOptionModule [ "services" "prosody" "ssl" "cert" ] [ "services" "prosody" "settings" "ssl" "certificate" ])
> +    (mkRenamedOptionModule [ "services" "prosody" "ssl" "extraOptions" ] [ "services" "prosody" "settings" "ssl" ])
> +    (mkRenamedOptionModule [ "services" "prosody" "admins" ] [ "services" "prosody" "settings" "admins" ])
> +    (mkRenamedOptionModule [ "services" "prosody" "authentication" ] [ "services" "prosody" "settings" "authentication" ])
> +    (mkChangedOptionModule [ "services" "prosody" "disco_items" ] [ "services" "prosody" "settings" "disco_items" ] (config:
> +      map ({ url, description }: [ url description ]) config.services.prosody.disco_items
> +    ))
> +    (mkChangedOptionModule [ "services" "prosody" "uploadHttp" ] [ "services" "prosody" "components" ] (config:

I didn't even know `mkChangedOptionModule` existed! My mind was blown as it cleaned up the code so much! 😃 

My only wish is that a function like this existed that I could use for submodules.
