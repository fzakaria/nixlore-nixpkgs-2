From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-irc: init at 0.17.1
Date: Thu, 28 May 2020 17:04:10 +0000
Message-ID: <89106.rc431990089@nixpkgs.nixlore.dev>
In-Reply-To: <89106.patch.fd424c9105ed@nixpkgs.nixlore.dev>
References: <89106@nixpkgs.nixlore.dev> <89106.patch.fd424c9105ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89106#discussion_r431990089
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix b/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  postInstall = ''
> +    makeWrapper '${nodejs}/bin/node' "$out/bin/matrix-appservice-irc" \
> +    --add-flags "$out/lib/node_modules/matrix-appservice-irc/app.js"
> +  '';
> +
> +  meta = with lib; {
> +    description = "A Matrix <--> IRC bridge";

```suggestion
    description = "Node.js IRC bridge for Matrix";
```

Also please add `homepage`
