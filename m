From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccache: 3.4.1 -> 3.7.10
Date: Sat, 27 Jun 2020 18:53:22 +0000
Message-ID: <91589.rc446556022@nixpkgs.nixlore.dev>
In-Reply-To: <91589.patch.4ec15456b333@nixpkgs.nixlore.dev>
References: <91589@nixpkgs.nixlore.dev> <91589.patch.4ec15456b333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91589#discussion_r446556022
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ccache/default.nix b/pkgs/development/tools/misc/ccache/default.nix
> @@ -2,11 +2,11 @@
> [...]
> +  version = "3.7.10";
>  
>    src = fetchurl {
> -    sha256 = "1pppi4jbkkj641cdynmc35jaj40jjicw7gj75ran5qs5886jcblc";
> -    url = "mirror://samba/ccache/${pname}-${version}.tar.xz";
> +    sha256 = "0a7dajdpnh14nmd10ji897rzqn6847lr36hdbig2rv7sxbc6d58c";
> +    url = "https://github.com/ccache/${pname}/releases/download/v${version}/${pname}-${version}.tar.xz";
>    };

Since the source is on GitHub now, we can use `fetchFromGitHub`:

```nix
  src = fetchFromGitHub {
    owner = pname;
    repo = pname;
    rev = "v${version}";
    sha256 = "0v6pvj50y18fxh2f6cx6xyg545xcpxfmrcg9bzbc6lc5acrvvjm7";
  };
```

`fetchFromGitHub` should also be added as an argument to the derivation at the top. `fetchurl` can be removed, since it is then not used anymore.
