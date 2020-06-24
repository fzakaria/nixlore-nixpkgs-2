From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mbim-network: init
Date: Wed, 24 Jun 2020 11:19:25 +0000
Message-ID: <91372.rc444822999@nixpkgs.nixlore.dev>
In-Reply-To: <91372.patch.e39e79017bc8@nixpkgs.nixlore.dev>
References: <91372@nixpkgs.nixlore.dev> <91372.patch.e39e79017bc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91372#discussion_r444822999
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mbim-network.nix b/nixos/modules/services/networking/mbim-network.nix
> @@ -0,0 +1,126 @@
> [...]
> +      postStop = "${netCmd} status | grep -q 'Status: deactivated'";
> +    };
> +in {
> +  options.services.mbim-network = {
> +    # Allow configuring zero or more MBIM devices with differing configurations.
> +    devices = mkOption {
> +      default = { };
> +      example = literalExample ''"/dev/cdc-wdm0".apn = "internet";'';

```suggestion
      example = { "/dev/cdc-wdm0".apn = "internet"; };
```
At least, the example should include the braces.
