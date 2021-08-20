From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phosh: 0.12.1 -> 0.13.1
Date: Fri, 20 Aug 2021 14:24:31 +0000
Message-ID: <133559.rc692988558@nixpkgs.nixlore.dev>
In-Reply-To: <133559.rc692975918@nixpkgs.nixlore.dev>
References: <133559@nixpkgs.nixlore.dev> <133559.rc692975918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133559#discussion_r692988558
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
> @@ -24,27 +26,20 @@
> [...]
> -    owner = "Librem5";
> +    domain = "gitlab.gnome.org";
> +    group = "World";
> +    owner = "Phosh";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "048g5sp9jgfiwq6n8my4msm7wy3pdhbg0wxqxvps4m8qf8wa7ffq";
> +    fetchSubmodules = true;

Unfortunately, gvc is a copylib and packaging it separately would be too much effort. Not sure about libcall-ui, maybe once it stabilizes.

But either way, they are explicitly linked as `subproject`, not a `dependency`:

https://gitlab.gnome.org/World/Phosh/phosh/-/blob/256730a8be2346cd1748d5336e334c25e977a461/meson.build#L145
