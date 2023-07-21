From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/acme: limit concurrent certificate generations
Date: Fri, 21 Jul 2023 05:12:42 +0000
Message-ID: <244511.rc1270231450@nixpkgs.nixlore.dev>
In-Reply-To: <244511.patch.52bdd0878ed8@nixpkgs.nixlore.dev>
References: <244511@nixpkgs.nixlore.dev> <244511.patch.52bdd0878ed8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244511#discussion_r1270231450
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -274,10 +315,15 @@ let
>          # Default permissions make the files unreadable by group + anon
>          # Need to be readable by group
>          chmod 640 *
> +        ${optionalString (!isNull(lockfileName)) ''
> +          # wrap up subshell, assign lock file to descriptor 3
> +          ) 3> /var/lib/acme/locks/${lockfileName}

Locks are generally better suited in a partition like /run/ where we get rid of old files on a reboot. This is not as important on posix locks, but still.
