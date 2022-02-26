From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switch-to-configuration: Document and test handling of socket-activated services
Date: Sat, 26 Feb 2022 00:42:03 +0000
Message-ID: <161838.rc815238592@nixpkgs.nixlore.dev>
In-Reply-To: <161838.patch.1def55752515@nixpkgs.nixlore.dev>
References: <161838@nixpkgs.nixlore.dev> <161838.patch.1def55752515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161838#discussion_r815238592
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/unit-handling.section.md b/nixos/doc/manual/development/unit-handling.section.md
> @@ -48,10 +48,19 @@ checks:
> [...]
> +    and socket-activated. If `X-StopIfChanged` is **not** set, the service
> +    is **restart**ed with the rest.
> +
> +  - If the socket-activated service does have `X-StopIfChanged` set (the
> +    default), the behavior depends on whether `ExecStop=` is set. If set, the
> +    `.socket` unit and the `.service` unit are **stop**ped and the `.socket`
> +    unit is **start**ed. This is required to prevent races. If `ExecStop=` is
> +    not set, there is no need to touch the `.socket` unit. Instead, the

This means that despite `stopIfChanged` being enabled, the old service will run until _after_ `etc` has been switched.
I don't think that's acceptable.
