From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: harden systemd units
Date: Sun, 16 May 2021 16:35:59 +0000
Message-ID: <123258.rc633110941@nixpkgs.nixlore.dev>
In-Reply-To: <123258.patch.7a10478ea7b9@nixpkgs.nixlore.dev>
References: <123258@nixpkgs.nixlore.dev> <123258.patch.7a10478ea7b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123258#discussion_r633110941
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -21,15 +21,41 @@ let
> [...]
> +      "AF_INET"
> +      "AF_INET6"
> +    ];
> +    RestrictNamespaces = true;
> +    RestrictRealtime = true;
> +    RestrictSUIDSGID = true;
> +    SystemCallArchitectures = "native";
> +    SystemCallFilter = "@system-service ~@resources ~@ipc ~@keyring ~@resources ~@setuid";

This is the most controversial part honestly.

As I understand it, in a mixed allow/deny list the evaluation goes from left to right and adds and removes things in order. So I add `@system-service`, then remove `@resources`, `@ipc`, etc. from it.

> If you specify both types of this option (i.e. allow-listing and deny-listing), the first encountered will take precedence and will dictate the default action (termination or approval of a system call). Then the next occurrences of this option will add or delete the listed system calls from the set of the filtered system calls, depending of its type and the default action. (For example, if you have started with an allow list rule for read() and write(), and right after it add a deny list rule for write(), then write() will be removed from the set.)

Honestly I'm now not sure, why `systemd-analyze security` still shows I allow `@privileged`. I'm not worried about `@privileged`, because we actually allow `@chown`.
