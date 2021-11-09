From: "dguenther" <dguenther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvscode-server: init at 1.62.0
Date: Tue, 09 Nov 2021 06:45:33 +0000
Message-ID: <145012.rc745327446@nixpkgs.nixlore.dev>
In-Reply-To: <145012.rc744533572@nixpkgs.nixlore.dev>
References: <145012@nixpkgs.nixlore.dev> <145012.rc744533572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145012#discussion_r745327446
X-GitHub-Login: dguenther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openvscode-server/default.nix b/pkgs/servers/openvscode-server/default.nix
> @@ -0,0 +1,183 @@
> [...]
> +
> +    makeWrapper "${nodejs}/bin/node" "$out/bin/openvscode-server" \
> +      --add-flags "$out/libexec/out/vs/server/main.js"
> +  '';
> +
> +  passthru = {
> +    prefetchYarnCache = lib.overrideDerivation yarnCache (d: {
> +      outputHash = lib.fakeSha256;

I deleted this section, from what I can tell it's not a common pattern in other packages.
