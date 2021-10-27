From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: use libwebsockets 4.x
Date: Wed, 27 Oct 2021 20:53:33 +0000
Message-ID: <123917.rc737838817@nixpkgs.nixlore.dev>
In-Reply-To: <123917.patch.065992e4f883@nixpkgs.nixlore.dev>
References: <123917@nixpkgs.nixlore.dev> <123917.patch.065992e4f883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123917#discussion_r737838817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mqtt/mosquitto/default.nix b/pkgs/servers/mqtt/mosquitto/default.nix
> @@ -8,13 +8,21 @@
> [...]
>  , fetchpatch
>  }:
>  
> +let
> +  # Mosquitto needs external poll enabled in libwebsockets.
> +  # Upstream does not recommend enabling it, so we'll only enable it here,
> +  # rather than enabling it for all users of libwebsockets.
> +  libwebsockets_ext_poll = libwebsockets.overrideAttrs (oldAttrs: {

```suggestion
  libwebsockets' = libwebsockets.overrideAttrs (oldAttrs: {
```
