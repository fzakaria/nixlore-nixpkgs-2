From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-lock-handler: init with corresponding package at 2.4.2
Date: Wed, 18 Oct 2023 15:06:46 +0000
Message-ID: <259196.rc1364050610@nixpkgs.nixlore.dev>
In-Reply-To: <259196@nixpkgs.nixlore.dev>
References: <259196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259196#discussion_r1364050610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/systemd-lock-handler/default.nix b/nixos/modules/services/system/systemd-lock-handler/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    systemd.user = {
> +      services.systemd-lock-handler = {
> +        description = "Logind lock event to systemd target translation";
> +        wantedBy = [ "default.target" ];
> +        serviceConfig = {
> +          Documentation = homepage;

```suggestion
          Documentation = "https://sr.ht/~whynothugo/systemd-lock-handler";
```
