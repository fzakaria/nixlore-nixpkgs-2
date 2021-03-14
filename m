From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: moodle: Add way to add plugins
Date: Sun, 14 Mar 2021 08:36:12 +0000
Message-ID: <112488.c798869595@nixpkgs.nixlore.dev>
In-Reply-To: <112488@nixpkgs.nixlore.dev>
References: <112488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112488#issuecomment-798869595
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moodle has the plugins inputs, where you can give plugins into the derivation.

~~~nix
{ pkgs, ... }:
let
  bbb = pkgs.moodle-utils.buildMoodlePlugin {
    name = "bigbluebuttonbn";
    src = pkgs.fetchzip {
      name = "bbb-moodle-plugin";
      url =
        "https://moodle.org/plugins/download.php/23293/mod_bigbluebuttonbn_moodle310_2019042011.zip";
      sha256 =
        "12aclcjm3wq8lz7ks3nk1pb0is2a2wljy7db6qjc2v4hjnybhrlq";
      extraPostFetch = ''
        echo fix perm: $out
        chmod a-w -R $out
      '';
    };
    pluginType = "mod";
  };
in pkgs.moodle.override { plugins = [ bbb ]; }
~~~
