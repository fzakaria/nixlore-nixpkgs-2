From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add ensureUsers option
Date: Thu, 10 Aug 2023 18:33:18 +0000
Message-ID: <248334.rc1290531622@nixpkgs.nixlore.dev>
In-Reply-To: <248334.patch.73032d413860@nixpkgs.nixlore.dev>
References: <248334@nixpkgs.nixlore.dev> <248334.patch.73032d413860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248334#discussion_r1290531622
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -702,6 +702,43 @@ in {
> [...]
> +      description = lib.mdDoc ''
> +        List of user accounts which get automatically created if they don't
> +        exist yet. This option does not delete accounts which are not listed
> +        anymore.
> +      '';
> +      example = {
> +        user1 = {
> +          passwordFile = /secrets/user1-localhost;

I think passwordFile options must be set with quoted strings, or else Nix will copy the secret into the world-readable Nix store at eval time (not so secret anymore).
