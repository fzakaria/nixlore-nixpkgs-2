From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: now uses nixpkgs.hostPlatform
Date: Thu, 13 Oct 2022 20:55:26 +0000
Message-ID: <195681.rc995115045@nixpkgs.nixlore.dev>
In-Reply-To: <195681.patch.f4ccaa51e00d@nixpkgs.nixlore.dev>
References: <195681@nixpkgs.nixlore.dev> <195681.patch.f4ccaa51e00d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195681#discussion_r995115045
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -483,7 +483,7 @@ in
>                        extraConfig = {
>                          _file = "module at ${__curPos.file}:${toString __curPos.line}";
>                          config = {
> -                          nixpkgs = { inherit localSystem; };
> +                          nixpkgs = { inherit hostPlatform; };

Maybe something like this, in order to support the old style as well.

```suggestion
                          nixpkgs =
                            if options.nixpkgs.hostPlatform.isDefined
                              then { inherit hostPlatform; }
                              else { inherit localSystem};
```
