From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mailman: don't leak MAILMAN_REST_API_PASS into the store
Date: Fri, 22 Jul 2022 11:11:32 +0000
Message-ID: <182261.rc927549435@nixpkgs.nixlore.dev>
In-Reply-To: <182261.rc926351675@nixpkgs.nixlore.dev>
References: <182261@nixpkgs.nixlore.dev> <182261.rc926351675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182261#discussion_r927549435
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
> @@ -383,6 +395,11 @@ in {
>        with open('/var/lib/mailman-web/settings_local.json') as f:
>            globals().update(json.load(f))
>  
> +      ${optionalString (cfg.restApiPassFile != null) ''
> +        with open('${cfg.restApiPassFile}') as f:
> +            MAILMAN_REST_API_PASS = f.read().rstrip('\n')

This will have the downside that we'd have to implement LoadCredential= for each service that is involved here, so I did this for simplicity and also consistency w/bindPassword for LDAP.

if we want to integrate LoadCredential here, this should be done in its own PR IMHO.
