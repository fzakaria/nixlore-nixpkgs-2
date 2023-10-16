From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adaptivemm: init at unstable-20230116
Date: Mon, 16 Oct 2023 23:19:30 +0000
Message-ID: <225782.rc1361351939@nixpkgs.nixlore.dev>
In-Reply-To: <225782.patch.6c3d98dd0e1e@nixpkgs.nixlore.dev>
References: <225782@nixpkgs.nixlore.dev> <225782.patch.6c3d98dd0e1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225782#discussion_r1361351939
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/adaptivemm.nix b/nixos/modules/services/misc/adaptivemm.nix
> @@ -0,0 +1,86 @@
> [...]
> +      systemPackages = [ cfg.package ];
> +      etc."sysconfig/adaptivemmd".source = "${cfg.package}/etc/sysconfig/adaptivemmd";
> +    };
> +
> +    systemd.services.adaptivemmd = {
> +      serviceConfig = {
> +        Type = "forking";
> +        EnvironmentFile = "/etc/sysconfig/adaptivemmd";

unless you have a strong suspicion that it would be beneficial to the average user to run this manually, I think I would just hide this file and keep the package away from the environment.

```suggestion
    systemd.services.adaptivemmd = {
      serviceConfig = {
        Type = "forking";
        EnvironmentFile = "${cfg.package}/etc/sysconfig/adaptivemmd";
```
