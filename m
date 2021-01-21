From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add cgit sub-service (v2)
Date: Thu, 21 Jan 2021 09:28:44 +0000
Message-ID: <110270.rc561722842@nixpkgs.nixlore.dev>
In-Reply-To: <110270.patch.345145db4121@nixpkgs.nixlore.dev>
References: <110270@nixpkgs.nixlore.dev> <110270.patch.345145db4121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110270#discussion_r561722842
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/cgit.nix b/nixos/modules/services/web-servers/nginx/cgit.nix
> @@ -0,0 +1,130 @@
> [...]
> +
> +        config = mkIf cfg.enable {
> +
> +          locations."${cfg.location}" = {
> +            root = "${pkgs.cgit}/cgit/";
> +            tryFiles = "$uri @cgit";
> +          };
> +          locations."~* ^/(cgit.(css|png)|favicon.ico|robots.txt)" = {

I think this actually should be
```suggestion
          locations."~ ^${cfg.location}/(cgit.(css|png)|favicon.ico|robots.txt)" = {
```
but I'm not 100% sure since I'm not too familiar with nginx's location matching.  From what I know `~*` would be a case-insensitive regex match, which seems wrong and `^/(...)` would only match correctly if `location = "/"`.  But again, I could be wrong.
