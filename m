From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nginxQuic: 3be953161026 -> 0af598651e33
Date: Mon, 27 Mar 2023 12:06:36 +0000
Message-ID: <207248.c1485027775@nixpkgs.nixlore.dev>
In-Reply-To: <207248@nixpkgs.nixlore.dev>
References: <207248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207248#issuecomment-1485027775
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hmmmmm, are we still unable to run QUIC and HTTP/2 side by side?
> 
> Example:
> 
> ```
>   server {
>     listen 0.0.0.0:443 quic reuseport ;
>     listen 0.0.0.0:443 http2 ssl reuseport ;
> ...
>   server {
>     listen 0.0.0.0:443 quic ;
>     listen 0.0.0.0:443 http2 ssl ;
> ```

I think our NixOS module needs to be updated to filter out automatically the incompatible clauses as per my last message so that we don't break HTTP3 users configuration (like me :D): https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/nginx/default.nix#L313-L329
