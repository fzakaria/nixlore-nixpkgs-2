From: "MidAutumnMoon" <MidAutumnMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{snowflake-proxy,yggdrasil,dex-oidc,prosody-filer}: set proper SystemCallFilter
Date: Tue, 25 Oct 2022 09:18:16 +0000
Message-ID: <197688.rc1004221584@nixpkgs.nixlore.dev>
In-Reply-To: <197688.rc1004217700@nixpkgs.nixlore.dev>
References: <197688@nixpkgs.nixlore.dev> <197688.rc1004217700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197688#discussion_r1004221584
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/yggdrasil.nix b/nixos/modules/services/networking/yggdrasil.nix
> @@ -180,7 +180,7 @@ in {
>          RestrictNamespaces = true;
>          RestrictRealtime = true;
>          SystemCallArchitectures = "native";
> -        SystemCallFilter = "~@clock @cpu-emulation @debug @keyring @module @mount @obsolete @raw-io @resources";
> +        SystemCallFilter = [ "@system-service" "~@privileged @keyring" ];

Because setting `@system-servoce` alone is enough to prohibit program from using these syscalls (https://github.com/systemd/systemd/blob/4856f63846fc794711e1b8ec970e4c56494cd320/src/shared/seccomp-util.c#L860).
