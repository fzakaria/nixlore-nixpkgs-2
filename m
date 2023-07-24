From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Mon, 24 Jul 2023 01:20:36 +0000
Message-ID: <241558.rc1271623455@nixpkgs.nixlore.dev>
In-Reply-To: <241558.rc1271506999@nixpkgs.nixlore.dev>
References: <241558@nixpkgs.nixlore.dev> <241558.rc1271506999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241558#discussion_r1271623455
X-GitHub-Login: happysalada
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

if we start getting failures on the package, I would say let's enable it. For now it's best to leave it disabled I think.
