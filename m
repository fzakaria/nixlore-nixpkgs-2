From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Sat, 28 Mar 2026 18:30:28 +0000
Message-ID: <198130.rc3005149104@nixpkgs.nixlore.dev>
In-Reply-To: <198130.rc2616570388@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev> <198130.rc2616570388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#discussion_r3005149104
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -1063,44 +1086,191 @@ in
> [...]
> +
> +              extraConfig = ''
> +                add_header Cache-Control 'public, max-age=2419200, immutable';
> +                add_header Content-Security-Policy "default-src 'none'; form-action 'none'";
> +                add_header X-Content-Type-Options 'nosniff';
> +                ${nginxCommonHeaders}
> +              '';
> +            };

The current version speeds up the processing of locations by the nginx web server.

Processing nginx location with use regex:
```
location /api/v1/streaming/ {
```
```
*360 test location: "/"
*360 test location: "sw.js"
*360 test location: "api/v1/streaming/"
*360 test location: ~ "^/(emoji|packs|system/accounts/avatars|system/media_attachments/files)"
*360 using configuration "/api/v1/streaming/"
```
```
location /sw.js {
```
```
*365 test location: "/"
*365 test location: "sw.js"
*365 test location: ~ "^/(emoji|packs|system/accounts/avatars|system/media_attachments/files)"
*365 using configuration "/sw.js"
```

Processing nginx location without use regex:
```
location ^~ /api/v1/streaming/ {
```
```
*358 test location: "/"
*358 test location: "sw.js"
*358 test location: "api/v1/streaming/"
*358 using configuration "/api/v1/streaming/"
```
```
location = /sw.js 
```
```
*366 test location: "/"
*366 test location: "sw.js"
*366 using configuration "=/sw.js"
```
