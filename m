From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wootility: 3.5.12 -> 4.4.5
Date: Fri, 19 Aug 2022 20:05:29 +0000
Message-ID: <178119.rc950525527@nixpkgs.nixlore.dev>
In-Reply-To: <178119.patch.acc483da207d@nixpkgs.nixlore.dev>
References: <178119@nixpkgs.nixlore.dev> <178119.patch.acc483da207d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178119#discussion_r950525527
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/wooting.nix b/nixos/modules/hardware/wooting.nix
> @@ -1,12 +1,51 @@
> [...]
> +  };
> +in
>  {
> -  options.hardware.wooting.enable =
> -    mkEnableOption "Enable support for Wooting keyboards";
> +  options.hardware.wooting = {
> +    enable = mkEnableOption "support for Wooting keyboards";
> +    xinput.enable = mkEnableOption "xinput support for Wooting keyboards";

We should probably mention that this is an `xboxdrv`-based solution. In theory a different xinput driver (like `xone`?) should also work.

```suggestion
    xinput.enable = mkEnableOption "xinput support for Wooting keyboards (via xboxdrv)";
```
