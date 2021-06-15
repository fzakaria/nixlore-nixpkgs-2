From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Flowblade
Date: Tue, 15 Jun 2021 01:34:29 +0000
Message-ID: <126569.rc651383689@nixpkgs.nixlore.dev>
In-Reply-To: <126569.patch.d68139154c08@nixpkgs.nixlore.dev>
References: <126569@nixpkgs.nixlore.dev> <126569.patch.d68139154c08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126569#discussion_r651383689
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/flowblade/default.nix b/pkgs/applications/video/flowblade/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jliljebl";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-/EkI3qiceB5eKTVQnpG+z4e6yaE9hDtn6I+iN/J+h/g=";
> +  };
> +
> +  buildInputs = [ ffmpeg frei0r sox gtk3 python_env gobject-introspection ladspaPlugins ];

```suggestion
  buildInputs = [ ffmpeg frei0r sox gtk3 gobject-introspection ladspaPlugins ]
    ++ python3.withPackages (ps: with ps; [ mlt-bindings pygobject3 dbus-python numpy pillow ]);
```
