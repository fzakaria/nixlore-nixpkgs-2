From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Wed, 14 Dec 2022 15:26:16 +0000
Message-ID: <192285.rc1048612638@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc1045148364@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc1045148364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1048612638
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

`dd` might perform a partial read, even though on Linux, reads of up to 256 bytes from `/dev/urandom` should always be satifisfied en bloc, but I prefer to not rely on that assumption, as the interface might change. `iflag=fullblock` ensures that `dd` always reads the full 16 bytes, even if a read were to return less than 16 bytes. An alternative could be to use `bs=1 count=16`, but that would result in 16 reads of one byte. Using `bs=16 count=1 iflag=fullblock` is the most efficient way that guarantees correct behaviour, even if the interface behaviour were to change in the future.

Relying on `openssl` feels unnecessarily convoluted as it will probably read 32 bytes from the same source to seed a CSPRNG and then produce 16 bytes from that. But I agree that it may be easier to use.
