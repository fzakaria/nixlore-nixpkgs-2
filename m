From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Sat, 07 Jan 2023 20:13:55 +0000
Message-ID: <209192.rc1064042556@nixpkgs.nixlore.dev>
In-Reply-To: <209192.patch.c0d9f21f50a9@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.patch.c0d9f21f50a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1064042556
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/cockpit.nix b/nixos/modules/services/monitoring/cockpit.nix
> @@ -0,0 +1,225 @@
> [...]
> +      environment = {
> +        G_MESSAGES_DEBUG = "cockpit-ws,cockpit-bridge";
> +        # upstream says that systemd ≥ 241 sets this automatically
> +        # RUNTIME_DIRECTORY = "/run/cockpit/tls";
> +      };
> +      serviceConfig = {
> +        RuntimeDirectory="cockpit/tls";
> +        ExecStartPre=[

```suggestion
        RuntimeDirectory = "cockpit/tls";
        ExecStartPre = [
```
same for all the ones below
