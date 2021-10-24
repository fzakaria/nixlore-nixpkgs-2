From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tests/k3s: add a single-node docker test, tweak the existing test
Date: Sun, 24 Oct 2021 12:47:18 +0000
Message-ID: <142706.rc735114099@nixpkgs.nixlore.dev>
In-Reply-To: <142706.rc735113974@nixpkgs.nixlore.dev>
References: <142706@nixpkgs.nixlore.dev> <142706.rc735113974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142706#discussion_r735114099
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/k3s.nix b/nixos/tests/k3s.nix
> @@ -1,78 +1,78 @@
> [...]
> -  };
> -  testPodYaml = pkgs.writeText "test.yml" ''
> +  let
> +    # A suitable k3s pause image, also used for the test pod
> +    pauseImage = pkgs.dockerTools.buildImage {
> +      name = "test.local/pause";
> +      tag = "local";
> +      contents = with pkgs; [ tini coreutils busybox ];

You could save space in the store and binary cache by using `dockerTools.streamLayeredImage`.
