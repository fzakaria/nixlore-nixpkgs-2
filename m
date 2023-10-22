From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] sourcehut: update all component; lots of fixes
Date: Sun, 22 Oct 2023 18:29:00 +0000
Message-ID: <245394.rc1367949824@nixpkgs.nixlore.dev>
In-Reply-To: <245394.patch.88a3d2a0b43e@nixpkgs.nixlore.dev>
References: <245394@nixpkgs.nixlore.dev> <245394.patch.88a3d2a0b43e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245394#discussion_r1367949824
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/service.nix b/nixos/modules/services/misc/sourcehut/service.nix
> @@ -222,6 +222,25 @@ in
> [...]
> +              add_header 'Content-Length' 0;
> +              return 204;
> +            }
> +
> +            add_header 'Access-Control-Allow-Origin' '*';
> +            add_header 'Access-Control-Allow-Methods' 'GET, POST, OPTIONS';
> +            add_header 'Access-Control-Allow-Headers' 'User-Agent,X-Requested-With,If-Modified-Since,Cache-Control,Content-Type,Range';
> +            add_header 'Access-Control-Expose-Headers' 'Content-Length,Content-Range';

Since this block is getting moved anyway, maybe we could spend the opportunity to dedupe the headers?

```suggestion
            add_header 'Access-Control-Allow-Origin' '*';
            add_header 'Access-Control-Allow-Methods' 'GET, POST, OPTIONS';
            add_header 'Access-Control-Allow-Headers' 'User-Agent,X-Requested-With,If-Modified-Since,Cache-Control,Content-Type,Range';
            
            if ($request_method = 'OPTIONS') {
              add_header 'Access-Control-Max-Age' 1728000;
              add_header 'Content-Type' 'text/plain; charset=utf-8';
              add_header 'Content-Length' 0;
              return 204;
            }

            add_header 'Access-Control-Expose-Headers' 'Content-Length,Content-Range';
```
