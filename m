From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrfs-assistant: init at 1.8
Date: Fri, 04 Aug 2023 02:42:39 +0000
Message-ID: <245930.rc1283916334@nixpkgs.nixlore.dev>
In-Reply-To: <245930.rc1283905444@nixpkgs.nixlore.dev>
References: <245930@nixpkgs.nixlore.dev> <245930.rc1283905444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245930#discussion_r1283916334
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/btrfs-assistant/default.nix b/pkgs/tools/misc/btrfs-assistant/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +      --replace '/usr/bin' "$out/bin"
> +
> +    substituteInPlace src/btrfs-assistant \
> +      --replace 'btrfs-assistant-bin' "$out/bin/btrfs-assistant-bin"
> +
> +    substituteInPlace src/btrfs-assistant-launcher \
> +      --replace 'btrfs-assistant' "$out/bin/btrfs-assistant"
> +  '';

It looks acceptable. `substitute*` functions warn when the pattern does not find a match, quite the opposite of `sed`.
