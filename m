From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plots: init at 0.8.5
Date: Fri, 21 Jul 2023 11:21:11 +0000
Message-ID: <244647.rc1270564914@nixpkgs.nixlore.dev>
In-Reply-To: <244647.patch.5ede8feb5c7d@nixpkgs.nixlore.dev>
References: <244647@nixpkgs.nixlore.dev> <244647.patch.5ede8feb5c7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244647#discussion_r1270564914
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plots/default.nix b/pkgs/applications/misc/plots/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    for lang_dir in help/*; do
> +      lang=$(basename "$lang_dir")
> +      install -D -t $out/share/help/$lang/plots/ $lang_dir/*
> +    done
> +  '';
> +
> +  meta = with lib; {
> +    description = "Plots is a graph plotting app for GNOME written on python.";

We generally don't repeat the program name in description, and don't put a dot at the end. I think I'd write it as `Graph plotting app for GNOME`. (That it's written in python isn't that relevant, I think, but if you want to keep it I belive it should be `written in [...]`, not `written on [...]`.)
