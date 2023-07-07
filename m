From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oddjob: init at 0.34.7
Date: Fri, 07 Jul 2023 20:58:51 +0000
Message-ID: <241974.rc1256467980@nixpkgs.nixlore.dev>
In-Reply-To: <241974@nixpkgs.nixlore.dev>
References: <241974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241974#discussion_r1256467980
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/oddjobd.nix b/nixos/modules/services/admin/oddjobd.nix
> @@ -0,0 +1,40 @@
> [...]
> +    systemd.packages = [ cfg.package ];
> +
> +    systemd.services.oddjobd = {
> +      wantedBy = ["multi-user.target"];
> +      after = ["network.target"];
> +      description = "DBUS Odd-job Daemon";
> +      enable = true;
> +      documentation = ["man:oddjobd(8)" "man:oddjobd.conf(5)"];

```suggestion
      wantedBy = [ "multi-user.target" ];
      after = [ "network.target" ];
      description = "DBUS Odd-job Daemon";
      enable = true;
      documentation = [ "man:oddjobd(8)" "man:oddjobd.conf(5)" ];
```
