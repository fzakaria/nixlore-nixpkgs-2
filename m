From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/buildbot-master: fix typo in services.buildbot-master.bpPort
Date: Thu, 04 Jun 2020 23:01:44 +0000
Message-ID: <89510.rc435598405@nixpkgs.nixlore.dev>
In-Reply-To: <89510.r424890765@nixpkgs.nixlore.dev>
References: <89510@nixpkgs.nixlore.dev> <89510.r424890765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89510#discussion_r435598405
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/buildbot.nix b/nixos/tests/buildbot.nix
> @@ -12,6 +12,7 @@ import ./make-test-python.nix {
>      bbmaster = { pkgs, ... }: {
>        services.buildbot-master = {
>          enable = true;
> +        pbPort = "'tcp:9989:interface=0.0.0.0'";

This hides the int bug in the test. The test can only test one of the two possible option types (int or connection string), so why not just leave it as the default?
