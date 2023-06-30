From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3.pkgs.scipy: 1.10.1 -> 1.11.1 & more
Date: Fri, 30 Jun 2023 16:48:57 +0000
Message-ID: <239969.rc1248083713@nixpkgs.nixlore.dev>
In-Reply-To: <239969.rc1244919121@nixpkgs.nixlore.dev>
References: <239969@nixpkgs.nixlore.dev> <239969.rc1244919121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239969#discussion_r1248083713
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -17,46 +22,140 @@
> [...]
> +    echo "Running meson setup"
> +    mkdir -p build
> +    meson setup \
> +      --cross-file=${crossFile} \
> +      -Dblas=${blasName} \
> +      -Dlapack=${lapackName} \
> +      build
> +  '';

> You have a point.. Why did you drop that Idea when you commented in 

...because I thought we already can use pip for multiple config-settings

> I still won't mind to add pipBuildFlags in anycase :)

+1, I think there will be many more use-cases for that
