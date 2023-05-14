From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rshim for Nvidia BlueField
Date: Sun, 14 May 2023 22:36:51 +0000
Message-ID: <231481.rc1193219833@nixpkgs.nixlore.dev>
In-Reply-To: <231481.rc1193192719@nixpkgs.nixlore.dev>
References: <231481@nixpkgs.nixlore.dev> <231481.rc1193192719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231481#discussion_r1193219833
X-GitHub-Login: nikstur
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

> Lines ending in a backslash are concatenated with the following line while reading and the backslash is replaced by a space character

from [systemd.syntax](https://www.freedesktop.org/software/systemd/man/systemd.syntax.html#).

I think for debugging by looking at the generated unit file, it's nice to have human-readable line breaks. However from a parsing perspective it makes no difference.
