From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Wed, 14 Dec 2022 17:31:32 +0000
Message-ID: <192285.rc1048764403@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc1045148364@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc1045148364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1048764403
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
> @@ -0,0 +1,1031 @@
> [...]
> +  genScript = writeShell {
> +    name = "akkoma-gen-cookie";
> +    runtimeInputs = with pkgs; [ coreutils util-linux ];
> +    text = ''
> +      install -m 0400 \
> +        -o ${escapeShellArg cfg.user } \
> +        -g ${escapeShellArg cfg.group} \
> +        <(dd if=/dev/urandom bs=16 count=1 iflag=fullblock status=none | hexdump -e '16/1 "%02x"') \

Reduced it to `hexdump -n 16 -e '"%02x"' /dev/urandom`. I copy‐edited it from someone else’s code, not realising that `hexdump` already has an option to limit the number of input bytes.
