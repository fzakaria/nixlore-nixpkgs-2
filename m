From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switch-to-configuration: Document and test handling of socket-activated services
Date: Sun, 27 Feb 2022 20:05:18 +0000
Message-ID: <161838.rc815485340@nixpkgs.nixlore.dev>
In-Reply-To: <161838.patch.1def55752515@nixpkgs.nixlore.dev>
References: <161838@nixpkgs.nixlore.dev> <161838.patch.1def55752515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161838#discussion_r815485340
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/unit-handling.section.md b/nixos/doc/manual/development/unit-handling.section.md
> @@ -48,10 +48,11 @@ checks:
> [...]
>  
>    - The last thing that is taken into account is whether the unit is a service
> -    and socket-activated. Due to a bug, this is currently only done when
> -    `X-StopIfChanged` is set. If the unit is socket-activated, the socket is
> -    stopped and started, and the service is stopped and to be started by socket
> -    activation.
> +    and socket-activated. If `X-StopIfChanged` is **not** set, the service
> +    is **restart**ed with the rest. If it is set both the service and the

"rest" sounds strange here. could be "others" or "other services that are marked to be restarted".

```suggestion
    is **restart**ed with the others. If it is set, both the service and the
```
