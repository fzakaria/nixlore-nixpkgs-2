From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jitsi-meet and prosody Added ownerallowkick patch and all_owners module
Date: Wed, 20 Apr 2022 09:31:03 +0000
Message-ID: <155755.rc853928790@nixpkgs.nixlore.dev>
In-Reply-To: <155755.patch.2411e6eecda2@nixpkgs.nixlore.dev>
References: <155755@nixpkgs.nixlore.dev> <155755.patch.2411e6eecda2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155755#discussion_r853928790
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -169,12 +169,33 @@ in
> [...]
>  
>    config = mkIf cfg.enable {
>      services.prosody = mkIf cfg.prosody.enable {
>        enable = mkDefault true;
>        xmppComplianceSuite = mkDefault false;
> +      package = mkIf cfg.prosody.withOwnerAllowKickPatch (
> +        pkgs.prosody.override { withOwnerAllowKickPatch = true ;    }
> +         );

```suggestion
      package = mkIf cfg.prosody.withOwnerAllowKickPatch (
        pkgs.prosody.override { withOwnerAllowKickPatch = true ; }
      );
```
