From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/roundcube: add tmp directory
Date: Fri, 17 Mar 2023 16:20:47 +0000
Message-ID: <221642.rc1140442644@nixpkgs.nixlore.dev>
In-Reply-To: <221642.patch.6263c4558032@nixpkgs.nixlore.dev>
References: <221642@nixpkgs.nixlore.dev> <221642.patch.6263c4558032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221642#discussion_r1140442644
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
> @@ -132,6 +132,7 @@ in
>        $config['plugins'] = [${concatMapStringsSep "," (p: "'${p}'") cfg.plugins}];
>        $config['des_key'] = file_get_contents('/var/lib/roundcube/des_key');
>        $config['mime_types'] = '${pkgs.nginx}/conf/mime.types';
> +      $config['temp_dir'] = '/tmp';

Add a comment explaining that Roundcube uses PHP-FPM which has `PrivateTmp=true` please
