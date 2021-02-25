From: "jpas" <jpas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wdomirror: init at unstable-2021-01-08
Date: Thu, 25 Feb 2021 08:42:11 +0000
Message-ID: <114316.rc582642130@nixpkgs.nixlore.dev>
In-Reply-To: <114316.rc582599498@nixpkgs.nixlore.dev>
References: <114316@nixpkgs.nixlore.dev> <114316.rc582599498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114316#discussion_r582642130
X-GitHub-Login: jpas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wdomirror/default.nix b/pkgs/tools/wayland/wdomirror/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "progandy";
> +    repo = "wdomirror";
> +    rev = "e4a4934e6f739909fbf346cbc001c72690b5c906";
> +    sha256 = "1fz0sajhdjqas3l6mpik8w1k15wbv65hgh9r9vdgfqvw5l6cx7jv";
> +  };
> +
> +  nativeBuildInputs = [ meson ninja pkg-config wayland wayland-protocols ];

I'm moving wayland to buildInputs, as it is definitely linked.

From my understanding wayland-protocols is used to generate sources, which are then compiled and linked into the final executable, so I don't think it needs to be in buildInputs. This may also solve the question in [wl-clipboard](https://github.com/NixOS/nixpkgs/blob/57231d7524d94dd992bb8726af8c941d11e2bee3/pkgs/tools/wayland/wl-clipboard/default.nix#L33).
