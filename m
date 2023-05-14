From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rshim for Nvidia BlueField
Date: Sun, 14 May 2023 18:50:59 +0000
Message-ID: <231481.rc1193192719@nixpkgs.nixlore.dev>
In-Reply-To: <231481.patch.5435eaaa4d34@nixpkgs.nixlore.dev>
References: <231481@nixpkgs.nixlore.dev> <231481.patch.5435eaaa4d34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231481#discussion_r1193192719
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rshim.nix b/nixos/modules/services/misc/rshim.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +    systemd.services.rshim = {
> +      after = [ "network.target" ];
> +      serviceConfig = {
> +        Restart = "always";
> +        Type = "forking";
> +        ExecStart = [
> +          (lib.concatStringsSep " \\\n" rshimCommand)

It seems a little odd to put \n here (how does systemd interpret this? it's not using typical shell semantics).
