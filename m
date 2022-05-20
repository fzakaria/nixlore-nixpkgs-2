From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitea: convert simple settings to freeform settings
Date: Fri, 20 May 2022 10:43:02 +0000
Message-ID: <173669.rc878007614@nixpkgs.nixlore.dev>
In-Reply-To: <173669.rc877963032@nixpkgs.nixlore.dev>
References: <173669@nixpkgs.nixlore.dev> <173669.rc877963032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173669#discussion_r878007614
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -386,11 +386,11 @@ in
> [...]
> -          DISABLE_SSH = false;
> -          SSH_PORT = cfg.ssh.clonePort;
> +          DISABLE_SSH = lib.mkDefault false;
> +          SSH_PORT = lib.mkDefault cfg.ssh.clonePort;
>          })
>          (mkIf (!cfg.ssh.enable) {
> -          DISABLE_SSH = true;
> +          DISABLE_SSH = lib.mkDefault true;

When a value in `settings` takes its value from an option I think it is best to avoid `mkDefault` because it forces the user to realize they are overriding an option. Usually the idea behind this is that they are probably impacting the module in more than one way... though that is not the case here.

At the same time arguably `.ssh.enable`, `.ssh.clonePort`, `.cookieSecure`, `.disableRegistration` shouldn't even be options because they provide no additional value over setting a value in `.settings`. Personally I think we should remove these options as a solution to achieve what @SuperSandro2000 wants...

Failing to remove the options I would suggest @SuperSandro2000 use a blanket `mapAttrs (name: mkForce) { ... }` in his personal configuration instead of `mkDefault` on settings derived from options instead.

... but seriously - remove the options which provide no additional value? Any objections?
