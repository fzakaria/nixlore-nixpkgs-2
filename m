From: "michaelshmitty" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Fri, 22 Dec 2023 09:22:29 +0000
Message-ID: <251687.rc1434879239@nixpkgs.nixlore.dev>
In-Reply-To: <251687.rc1431382709@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.rc1431382709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1434879239
X-GitHub-Login: michaelshmitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
> @@ -0,0 +1,213 @@
> [...]
> +        #
> +        # resolver = {};
> +
> +        virtualHosts = mkMerge [
> +          {
> +            "${mainDomain}" = {
> +              serverAliases = if isNull cfg.config.httpSafeOrigin then [ ] else [ sandboxDomain ];
> +              # NOTE: I see no reason not to enable ACME and forcing SSL if you enable Nginx for

I think a web service should do something useful and secure out of the box with a minimal amount of configuration beyond setting `enable = true;`. Most services I looked at for inspiration do this, albeit not setting `configureNginx` default to `true` maybe.
See https://search.nixos.org/options?channel=23.11&show=services.mastodon.configureNginx or https://search.nixos.org/options?channel=23.11&show=services.lemmy.nginx.enable
Or provide an interface to the underlying nginx configuration (I believe this was brought up earlier in this PR):
https://search.nixos.org/options?channel=23.11&show=services.bookstack.nginx

But that's just my opinion and may not be the common approach.
