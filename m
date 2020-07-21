From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud: restrict web server support to nginx; stop sharing nginx user/group; improve setup service
Date: Tue, 21 Jul 2020 21:33:12 +0000
Message-ID: <93584.rc458401226@nixpkgs.nixlore.dev>
In-Reply-To: <93584.patch.128dbb31cca3@nixpkgs.nixlore.dev>
References: <93584@nixpkgs.nixlore.dev> <93584.patch.128dbb31cca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93584#discussion_r458401226
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -71,6 +73,19 @@ in {
>        description = "Which package to use for the Nextcloud instance.";
>        relatedPackages = [ "nextcloud17" "nextcloud18" "nextcloud19" ];
>      };
> +    user = mkOption {

What is the purpose of a configurable `user` option?

If the user is configurable then we should follow the pattern of conditionally provisioning users only if the default value is specified:
```
users.users.nextcloud = optionalAttrs (cfg.user == "nextcloud") {
  ...
};
```
