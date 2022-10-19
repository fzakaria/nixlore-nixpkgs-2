From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Apache Kafka upgrade to 3.x
Date: Wed, 19 Oct 2022 07:36:21 +0000
Message-ID: <185169.c1283563543@nixpkgs.nixlore.dev>
In-Reply-To: <185169@nixpkgs.nixlore.dev>
References: <185169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185169#issuecomment-1283563543
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@polynomial Looks good to me except for some minor nits!

1) The `passthru.jre` attribute must exist for the tests to pass

```
❯ nix-build nixos/tests/kafka.nix
warning: Nix search path entry '/etc/nix/overlays/default.nix' does not exist, ignoring
error: attribute 'jre' missing

       at /home/sarah/src/nixpkgs/nixos/modules/services/misc/apache-kafka.nix:111:17:

          110|       description = lib.mdDoc "The JRE with which to run Kafka";
          111|       default = cfg.package.passthru.jre;
             |                 ^
          112|       defaultText = literalExpression "pkgs.apacheKafka.passthru.jre";
(use '--show-trace' to show detailed location information)
```

2) The commit messages should conform to the contribution guidelines. You could squash all this into: `apacheKafka: Updates up to 3.3` and keep the rest of the information after a newline, that would be great!

3) The tests include some old command line flags that need adjustment (it must now bootstrap via a broker and not via zookeeper, which should be fine for all remaining versions, so it's just a search and replace to get them to pass)

If you want me to take care of the rest, let me know! I'm happy to squash up your work and fix the tests :smile_cat:
