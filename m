From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{snowflake-proxy,yggdrasil,dex-oidc,prosody-filer}: set proper SystemCallFilter
Date: Tue, 25 Oct 2022 09:29:27 +0000
Message-ID: <197688.rc1004234100@nixpkgs.nixlore.dev>
In-Reply-To: <197688.rc1004217700@nixpkgs.nixlore.dev>
References: <197688@nixpkgs.nixlore.dev> <197688.rc1004217700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197688#discussion_r1004234100
X-GitHub-Login: tomfitzhenry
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

Prior to this PR the allowed syscalls are: ALL except `@clock @cpu-emulation @debug @keyring @module @mount @obsolete @raw-io @resources`

This change proposes that the allowed syscalls are: https://github.com/systemd/systemd/blob/4856f63846fc794711e1b8ec970e4c56494cd320/src/shared/seccomp-util.c#L864-L923 except `@privileged @keyring`.

The net difference is that:
* `@resources` is now in the allowlist
    * This is fine and the intent of the PR.
* ALL except https://github.com/systemd/systemd/blob/4856f63846fc794711e1b8ec970e4c56494cd320/src/shared/seccomp-util.c#L864-L923 are no longer in the allowlist
    * It's not clear that this is fine. Could some of those syscalls be used by the service? Package authors should LGTM this.
