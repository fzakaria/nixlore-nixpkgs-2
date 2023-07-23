From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Sun, 23 Jul 2023 17:57:33 +0000
Message-ID: <241558.rc1271506999@nixpkgs.nixlore.dev>
In-Reply-To: <241558.patch.c11849c760e4@nixpkgs.nixlore.dev>
References: <241558@nixpkgs.nixlore.dev> <241558.patch.c11849c760e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241558#discussion_r1271506999
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
> @@ -0,0 +1,204 @@
> [...]
> +  ++ lib.optionals (!shapWorks) [
> +    "test_shapley_text"
> +  ];
> +  disabledTestPaths = [
> +    # makes pytest freeze 50% of the time
> +    "test/test_interfaces.py"
> +  ];
> +  #pytestFlagsArray = [ "-x" "-W" "ignore" ]; # uncomment for debugging help

Can't we enable this by default to better debug hydra builds immediately? Would that be to spammy?
