From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] matrix-appservice-irc: init at 0.25.0
Date: Mon, 22 Feb 2021 17:20:34 +0000
Message-ID: <113988.rc580434062@nixpkgs.nixlore.dev>
In-Reply-To: <113988.patch.92acecb548d7@nixpkgs.nixlore.dev>
References: <113988@nixpkgs.nixlore.dev> <113988.patch.92acecb548d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113988#discussion_r580434062
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix b/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +in
> +ourNodePackages."${packageName}".override {
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ nodePackages.node-gyp-build ];
> +
> +  postInstall = ''
> +    makeWrapper '${nodejs}/bin/node' "$out/bin/matrix-appservice-irc" \
> +    --add-flags "$out/lib/node_modules/matrix-appservice-irc/app.js"

```suggestion
      --add-flags "$out/lib/node_modules/matrix-appservice-irc/app.js"
```
