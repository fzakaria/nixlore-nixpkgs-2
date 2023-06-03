From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: init at 0.9.2
Date: Sat, 03 Jun 2023 09:06:21 +0000
Message-ID: <234977.rc1215358381@nixpkgs.nixlore.dev>
In-Reply-To: <234977.rc1214865036@nixpkgs.nixlore.dev>
References: <234977@nixpkgs.nixlore.dev> <234977.rc1214865036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234977#discussion_r1215358381
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/livebook/default.nix b/pkgs/servers/web-apps/livebook/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-khC3gtRvywgAY6qHslZgAV3kmziJgKhdCB8CDg/HkIU=";
> +  };
> +
> +  mixFodDeps = beamPackages.fetchMixDeps {
> +    pname = "mix-deps-${pname}";
> +    inherit src version;
> +    sha256 = "rwWGs4fGeuyV6BBFgCyyDwKf/YLgs1wY0xnHYy8iioE=";

Unfortunately, I don't think `fetchMixDeps` supports using `hash` instead of `sha256` right now. At least, this is the error I get when I try:

```
$ nix-build -A livebook
error: anonymous function at /home/munksgaard/src/nixpkgs/pkgs/development/beam-modules/fetch-mix-deps.nix:3:1 called without required argument 'sha256'

       at /home/munksgaard/src/nixpkgs/pkgs/servers/web-apps/livebook/default.nix:21:16:

           20|
           21|   mixFodDeps = beamPackages.fetchMixDeps {
             |                ^
           22|     pname = "mix-deps-${pname}";
(use '--show-trace' to show detailed location information)
```
