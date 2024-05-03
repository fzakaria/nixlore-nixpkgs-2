From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glorytun: init at 0.3.4
Date: Fri, 03 May 2024 07:17:55 +0000
Message-ID: <153356.rc1588826088@nixpkgs.nixlore.dev>
In-Reply-To: <153356.patch.a9efae408793@nixpkgs.nixlore.dev>
References: <153356@nixpkgs.nixlore.dev> <153356.patch.a9efae408793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153356#discussion_r1588826088
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/glorytun.nix b/nixos/modules/services/networking/glorytun.nix
> @@ -0,0 +1,238 @@
> [...]
> +      script = let
> +        bindStr = concatStringsSep " " ([ "${values.bindAddress}" ]
> +          ++ optional (values.bindPort != null) "${bindPort}");
> +        remoteStr = optional (values.remoteAddress != null)
> +          (concatStringsSep " " ([ "to ${values.remoteAddress}" ]
> +            ++ optional (values.remotePort != null) "${values.remotePort}"));
> +        setup = concatStringsSep " "
> +          ([ "exec ${cfg.package}/bin/glorytun bind ${bindStr}" ] ++ remoteStr

```suggestion
          ([ "exec ${lib.getExe cfg.package} bind ${bindStr}" ] ++ remoteStr
```
