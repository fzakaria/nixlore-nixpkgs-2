From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb2: init at v2.0.2
Date: Sun, 22 Nov 2020 00:30:05 +0000
Message-ID: <104484.rc528261487@nixpkgs.nixlore.dev>
In-Reply-To: <104484.rc528204506@nixpkgs.nixlore.dev>
References: <104484@nixpkgs.nixlore.dev> <104484.rc528204506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104484#discussion_r528261487
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/influxdb2/default.nix b/pkgs/servers/nosql/influxdb2/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +  ui = mkYarnPackage {
> +    src = src;
> +    packageJSON = "${src}/ui/package.json";
> +    yarnLock = "${src}/ui/yarn.lock";
> +    extraBuildInputs = [ git ];
> +    configurePhase = ''
> +      cp -r $node_modules ui/node_modules
> +      rsync -r $node_modules/../deps/chronograf-ui/node_modules/ ui/node_modules

I had some issues where yarn was angry when I put symlinks in node_modules, but I was having other problems as well. I'll see if I can avoid copying all this stuff around.
