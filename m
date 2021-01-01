From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana-image-renderer: init at 2020-12-01
Date: Fri, 01 Jan 2021 20:39:00 +0000
Message-ID: <108142.rc550804650@nixpkgs.nixlore.dev>
In-Reply-To: <108142.rc550803720@nixpkgs.nixlore.dev>
References: <108142@nixpkgs.nixlore.dev> <108142.rc550803720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108142#discussion_r550804650
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana-image-renderer/default.nix b/pkgs/servers/monitoring/grafana-image-renderer/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    install_path="$out/libexec/grafana-image-renderer"
> +    mkdir -p $install_path
> +    cp -R ../../node_modules $install_path
> +    cp -R ./!(node_modules) $install_path
> +    popd
> +
> +    mkdir -p $out/bin
> +    cat >$out/bin/grafana-image-renderer <<EOF

`makeWrapper` lacks the possibility to do `node filename`. Also, `app.js` isn't even executable and doesn't have a shebang.
