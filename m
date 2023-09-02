From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] spdlog: 1.11.0 -> 1.12.0
Date: Sat, 02 Sep 2023 11:32:58 +0000
Message-ID: <250435.rc1313811869@nixpkgs.nixlore.dev>
In-Reply-To: <250435.rc1312945001@nixpkgs.nixlore.dev>
References: <250435@nixpkgs.nixlore.dev> <250435.rc1312945001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250435#discussion_r1313811869
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/lokinet/default.nix b/pkgs/applications/networking/p2p/lokinet/default.nix
> @@ -8,13 +8,18 @@
> [...]
> +, fmt_9
>  , sqlite
>  , systemd
>  , unbound
>  , zeromq
>  }:
> +let
> +  spdlog' = spdlog.override {

> It's related, but linking to this issue would be rather confusing.

How about something like this:

```
# Upstream has received reports of incompatibilities with fmt, and other
# dependencies, see: https://github.com/oxen-io/lokinet/issues/2200
```
