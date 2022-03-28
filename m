From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: add `wait-online` options
Date: Mon, 28 Mar 2022 23:12:15 +0000
Message-ID: <166142.rc836925298@nixpkgs.nixlore.dev>
In-Reply-To: <166142.patch.d113e4e06e48@nixpkgs.nixlore.dev>
References: <166142@nixpkgs.nixlore.dev> <166142.patch.d113e4e06e48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166142#discussion_r836925298
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -1777,6 +1824,10 @@ in
>  
>        systemd.services.systemd-networkd-wait-online = {
>          wantedBy = [ "network-online.target" ];
> +        serviceConfig.ExecStart = [
> +          ""
> +          "${config.systemd.package}/lib/systemd/systemd-networkd-wait-online ${concatStringsSep " " cfg.wait-online.extraArgs}"

maybe?
```suggestion
          "${config.systemd.package}/lib/systemd/systemd-networkd-wait-online ${utils.escapeSystemdExecArgs cfg.wait-online.extraArgs}"
```
also for the templated target. though this might be a case where we really *don't* want to escape, but that seems somewhat doubtful for either instance.
