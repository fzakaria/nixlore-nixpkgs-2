From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Thu, 21 Jan 2021 22:01:41 +0000
Message-ID: <109561.rc562226212@nixpkgs.nixlore.dev>
In-Reply-To: <109561.patch.ff43bbe53e37@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.patch.ff43bbe53e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r562226212
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-dendrite.nix b/nixos/modules/services/misc/matrix-dendrite.nix
> @@ -0,0 +1,179 @@
> [...]
> +            Type = "oneshot";
> +            DynamicUser = true;
> +            StateDirectory = cfg.stateDir;
> +            WorkingDirectory = workingDir;
> +            RemainAfterExit = true;
> +          };
> +          script = lib.strings.concatStringsSep " " ([
> +            "generate-keys"

I suggest doing this the same as the other service, so removing the `path = [ matrix-dendrite ]` and using
```nix
{
  serviceConfig.ExecStart = [ "${matrix-dendrite}/bin/generate-keys" ... ];
}
```
instead
