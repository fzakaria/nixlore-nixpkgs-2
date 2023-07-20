From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.tensorflow-datasets: 4.8.2 -> 4.9.2
Date: Thu, 20 Jul 2023 19:54:34 +0000
Message-ID: <243010.rc1269903287@nixpkgs.nixlore.dev>
In-Reply-To: <243010.rc1269873286@nixpkgs.nixlore.dev>
References: <243010@nixpkgs.nixlore.dev> <243010.rc1269873286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243010#discussion_r1269903287
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/para/default.nix b/pkgs/development/python-modules/para/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-RsMjKunY6p2IbP0IzdESiSICvthkX0C2JVWXukz+8hc=";
> +  };
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  checkInputs = [ nose ];

good point! this actually raises a question i hadn't considered previously: is there ever a situation in which something should be in `checkInputs`? it seems like things should always just be in `nativeCheckInputs`?
