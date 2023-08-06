From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hostmux: init at 1.4.0
Date: Sun, 06 Aug 2023 14:05:47 +0000
Message-ID: <247328.rc1285223793@nixpkgs.nixlore.dev>
In-Reply-To: <247328.patch.3e6408a569d3@nixpkgs.nixlore.dev>
References: <247328@nixpkgs.nixlore.dev> <247328.patch.3e6408a569d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247328#discussion_r1285223793
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hostmux/default.nix b/pkgs/tools/misc/hostmux/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    substituteInPlace hostmux \
> +      --replace "SSH_CMD=ssh" "SSH_CMD=${openssh}/bin/ssh" \
> +      --replace "tmux -2" "${tmux}/bin/tmux -2" \
> +      --replace "tmux split-window" "${tmux}/bin/tmux split-window" \
> +      --replace "tmux select-layout" "${tmux}/bin/tmux select-layout" \
> +      --replace "tmux show-window-option" "${tmux}/bin/tmux show-window-option" \
> +      --replace "tmux set-window-option" "${tmux}/bin/tmux set-window-option" \
> +      --replace "tmux send-keys" "${tmux}/bin/tmux send-keys"

```suggestion
      --replace "tmux " "${tmux}/bin/tmux "
```
Note the space after tmux.
I believe that should suffice.
