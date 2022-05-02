From: "MikePlayle" <MikePlayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: Don't look for plugins in the store path
Date: Mon, 02 May 2022 10:49:40 +0000
Message-ID: <171126.c1114718265@nixpkgs.nixlore.dev>
In-Reply-To: <171126@nixpkgs.nixlore.dev>
References: <171126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171126#issuecomment-1114718265
X-GitHub-Login: MikePlayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure. Here's a Nix expression that demonstrates the problem.
```
{ pkgs ? import <nixpkgs> {} }:

with pkgs;

let
  rabbitmq-delimiter-exchange = stdenv.mkDerivation rec {
    version = "v3.8.x";
    pname = "rabbitmq_delimiter_exchange";

    src = fetchFromGitHub {
      owner = "whitfin";
      repo = "rabbitmq-delimiter-exchange";
      rev = "${version}";
      sha256 = "SNuuZ5HH7+rlmMX0DDI1gdgdl1t0R1Y9EDJUx5R7IUQ=";
    };

    buildInputs = [ erlang elixir (beam.packagesWith erlang).hex git curl python rsync zip which ];

    buildPhase = ''
      export HOME=`pwd`
      export GIT_SSL_CAINFO="${cacert}/etc/ssl/certs/ca-bundle.crt"
      export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
      make dist
    '';

    installPhase = ''
      mkdir -p $out/plugins
      cp -r plugins/rabbitmq_delimiter_exchange* $out/plugins/
    '';
  };

in
dockerTools.buildLayeredImage {
  name = "rabbitmq-container";
  tag = "latest";
  contents = [
    tini
    bashInteractive
    coreutils
    rabbitmq-server
    rabbitmq-delimiter-exchange
  ];
  config = {
    Entrypoint = [
      "/bin/tini" "--"
      "/bin/bash"
    ];
  };
}
```
Build this and start the resulting Docker container. Run `rabbitmq-plugins list` and note that the `rabbitmq-delimiter-exchange` plugin is not shown in the output.

One way to fix it and make the plugin visible is to run

`cp -r /plugins/rabbitmq_delimiter_exchange-0.0.0/ /nix/store/y8ihxmnnjbmh3w268gjdgjzz9hw8bwfj-rabbitmq-server-3.9.14/plugins/`

This is very naughty because it modifies the contents of the Nix store!

Another way to make the plugin visible is to run

`export RABBITMQ_PLUGINS_DIR=/plugins`

How should I package the `rabbitmq-delimiter-exchange` plugin? I don't see how to do this without changing the server's plugin search path. I could fix this by setting the `RABBITMQ_PLUGINS_DIR` environment variable externally, but this feels like it shouldn't be necessary. Surely it should be possible to install an out-of-tree plugin from its own package without having to do this?
