From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Mon, 24 Jul 2023 09:32:34 +0000
Message-ID: <241558.rc1271996800@nixpkgs.nixlore.dev>
In-Reply-To: <241558.rc1271538972@nixpkgs.nixlore.dev>
References: <241558@nixpkgs.nixlore.dev> <241558.rc1271538972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241558#discussion_r1271996800
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
> @@ -0,0 +1,204 @@
> [...]
> +    hash = "sha256-oG97GwehyBWjWXzDqyfj+x2mAfM6OQhYKdA3j0Rv8Vs=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace requirements.txt \
> +      --replace \
> +        "mdit-py-plugins<=0.3.3" \
> +        "mdit-py-plugins"

It worked for me months ago, but you have to be careful with the capitalization and `-` and so on in the strings and can't just use the pname of the dep.
