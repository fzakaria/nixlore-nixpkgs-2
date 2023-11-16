From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Thu, 16 Nov 2023 22:49:23 +0000
Message-ID: <108063.rc1396461303@nixpkgs.nixlore.dev>
In-Reply-To: <108063.rc1367410732@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev> <108063.rc1367410732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#discussion_r1396461303
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixpkgs-manual-mmdoc-watch/default.nix b/pkgs/tools/nix/nixpkgs-manual-mmdoc-watch/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  done
> +  }
> +  trap killbg EXIT
> +  pids=()
> +  ${python3}/bin/python -m http.server --directory ./result &
> +  pids+=($!)
> +  trap exit SIGINT
> +  while true; do find doc pkgs/tools/nix/nixpkgs-manual-mmdoc/ | ${entr}/bin/entr -cd ${np-build}/bin/np-build; done

```suggestion
  while inotifywait -e modify -e create doc pkgs/tools/nix/nixpkgs-manual-mmdoc; do nix-build . -A nixpkgs-manual-mmdoc; done
```

More uses if needed
https://github.com/search?q=lang%3Ash+%2Fwhile.%2Binotify%2F&type=code
