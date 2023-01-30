From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fail2ban: 0.11.2 -> 1.0.2
Date: Mon, 30 Jan 2023 14:38:33 +0000
Message-ID: <203236.rc1090709873@nixpkgs.nixlore.dev>
In-Reply-To: <203236.patch.12db8314d734@nixpkgs.nixlore.dev>
References: <203236@nixpkgs.nixlore.dev> <203236.patch.12db8314d734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203236#discussion_r1090709873
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -274,26 +274,16 @@ in
>        "fail2ban/filter.d".source = "${cfg.package}/etc/fail2ban/filter.d/*.conf";
>      };
>  
> +    systemd.packages = [ cfg.package ];
>      systemd.services.fail2ban = {
> -      description = "Fail2ban Intrusion Prevention System";
> -
>        wantedBy = [ "multi-user.target" ];

Thats also in the service, not sure if we need to repeat it here
