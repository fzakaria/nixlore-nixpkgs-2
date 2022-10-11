From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Tue, 11 Oct 2022 00:09:13 +0000
Message-ID: <192285.rc991713846@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc991293482@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc991293482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r991713846
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.md b/nixos/modules/services/web-apps/akkoma.md
> @@ -0,0 +1,136 @@
> [...]
> +    hideSiteFavicon = true;
> +    postContentType = "text/markdown";
> +    showNavShortcuts = false;
> +  });;
> +in pkgs.runCommand "pleroma-fe" {
> +  nativeBuildInputs = with pkgs; [ jq ];
> +} ''
> +  cp -R --reflink=auto ${pkgs.akkoma-frontends.pleroma-fe} $out

Since the service uses bind mounts to merge the frontends into the state directory, that would work as long as the symlink targets are absolute paths and confinement is disabled.

With confinement enabled, the symlinks would likely point to paths which don’t exist in the mount namespace, unless added explicitly.

Would hard links be a suitable alternative?

```Shell
cp -lR ${pkgs.akkoma-frontends.pleroma-fe} $out
rm $out/static/config.json
jq -s add ${pkgs.akkoma-frontends.pleroma-fe}/static/config.json ${config} >$out/static/config.json
```
