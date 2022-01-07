From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/teleport: init + tests
Date: Fri, 07 Jan 2022 11:30:00 +0000
Message-ID: <153825.rc780206953@nixpkgs.nixlore.dev>
In-Reply-To: <153825.patch.0806c2602a21@nixpkgs.nixlore.dev>
References: <153825@nixpkgs.nixlore.dev> <153825.patch.0806c2602a21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153825#discussion_r780206953
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/teleport.nix b/nixos/modules/services/networking/teleport.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +    systemd.services.teleport = {
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      serviceConfig = {
> +        ExecStart = "${pkgs.teleport}/bin/teleport start" +
> +          optionalString (length cmdlineArgs != 0) (" \\\n  " +
> +            concatStringsSep " \\\n  " cmdlineArgs);

the args should probably be escaped so systemd won't expand %specifiers in the arguments:
```suggestion
          optionalString (length cmdlineArgs != 0) (" \\\n  " +
            concatMapStringsSep " \\\n  " builtins.toJSON cmdlineArgs);
```
`toJSON` just so happens to produce the correct escaping for systemd as well.

also: why add line continuations here? just curious.
