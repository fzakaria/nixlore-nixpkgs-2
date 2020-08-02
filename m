From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: fix https redirect
Date: Sun, 02 Aug 2020 13:33:54 +0000
Message-ID: <94551.rc464079196@nixpkgs.nixlore.dev>
In-Reply-To: <94551.patch.f7b6bfd11357@nixpkgs.nixlore.dev>
References: <94551@nixpkgs.nixlore.dev> <94551.patch.f7b6bfd11357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94551#discussion_r464079196
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dokuwiki.nix b/nixos/modules/services/web-apps/dokuwiki.nix
> @@ -359,8 +359,7 @@ in
>                fastcgi_param SCRIPT_FILENAME $document_root$fastcgi_script_name;
>                fastcgi_param REDIRECT_STATUS 200;
>                fastcgi_pass unix:${config.services.phpfpm.pools."dokuwiki-${hostName}".socket};
> -              fastcgi_param HTTPS on;

`${optionalString (...) "fastcgi_param HTTPS on;}`
