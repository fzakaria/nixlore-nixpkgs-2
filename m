From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Wed, 14 Dec 2022 17:08:38 +0000
Message-ID: <192285.rc1048740045@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc1045148364@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc1045148364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1048740045
X-GitHub-Login: robryk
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

> dd might perform a partial read

Then please just don't use it, and instead do `head -c <NUM> < /dev/urandom` (or `openssl rand` or something else). Using dd here just creates potential for confusion and future mistakes.
