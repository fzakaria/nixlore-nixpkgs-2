From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hostmux: init at 1.4.0
Date: Sun, 06 Aug 2023 02:44:39 +0000
Message-ID: <247328.rc1285144972@nixpkgs.nixlore.dev>
In-Reply-To: <247328.patch.3e6408a569d3@nixpkgs.nixlore.dev>
References: <247328@nixpkgs.nixlore.dev> <247328.patch.3e6408a569d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247328#discussion_r1285144972
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hostmux/default.nix b/pkgs/tools/misc/hostmux/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    description =
> +      "Small wrapper script for tmux to easily connect to a series of hosts via ssh and open a split pane for each of the hosts.";
> +    downloadPage = "https://github.com/hukl/hostmux/releases/";
> +    homepage = "https://github.com/hukl/hostmux";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ fernsehmuell ];
> +    platforms = with platforms; linux ++ darwin;
> +  };

```suggestion
  meta = {
    description = "Small wrapper script for tmux to easily connect to a series of hosts via ssh and open a split pane for each of the hosts";
    homepage = "https://github.com/hukl/hostmux";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ fernsehmuell ];
    platforms = lib.platforms.unix;
  };
```
