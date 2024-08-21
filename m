From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kasmweb: 1.12.0 -> 1.15.0
Date: Wed, 21 Aug 2024 13:52:23 +0000
Message-ID: <246777.rc1725096254@nixpkgs.nixlore.dev>
In-Reply-To: <246777.rc1724709653@nixpkgs.nixlore.dev>
References: <246777@nixpkgs.nixlore.dev> <246777.rc1724709653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246777#discussion_r1725096254
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kasmweb/initialize_kasmweb.sh b/nixos/modules/services/web-apps/kasmweb/initialize_kasmweb.sh
> @@ -60,11 +55,11 @@ else
>      echo "export SERVER_ID=$SERVER_ID" >> @datastorePath@/ids.env
>  
>      mkdir -p @datastorePath@/certs
> -    openssl req -x509 -nodes -days 1825 -newkey rsa:2048 -keyout @datastorePath@/certs/kasm_nginx.key -out @datastorePath@/certs/kasm_nginx.crt -subj "/C=US/ST=VA/L=None/O=None/OU=DoFu/CN=$(hostname)/emailAddress=none@none.none" 2> /dev/null
> +    openssl req -x509 -nodes -days 1825 -newkey rsa:2048 -keyout @datastorePath@/certs/kasm_nginx.key -out @datastorePath@/certs/kasm_nginx.crt -subj "/C=US/ST=VA/L=None/O=None/OU=DoFu/CN=$(@coreutils@/bin/hostname)/emailAddress=none@none.none" 2> /dev/null

ok. resolved.
