From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: validate config at build time
Date: Thu, 22 Dec 2022 15:02:31 +0000
Message-ID: <205561.c1362943565@nixpkgs.nixlore.dev>
In-Reply-To: <205561@nixpkgs.nixlore.dev>
References: <205561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205561#issuecomment-1362943565
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This breaks in presence of backend DNS names in nginx configuration, since the sandbox can't access DNS:
> 
> ```
> 2022/12/22 04:39:50 [emerg] 7#7: host not found in upstream "xxx.yyy.zzz" in /build/conf:793
> ```
> 
> ```
> proxy_pass https://xxx.yyy.zzz:443;
> ```

Do you think it's a dealbreaker even if `services.nginx.validateConfig = false;` would disable this feature?
