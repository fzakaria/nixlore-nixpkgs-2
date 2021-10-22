From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-manual: init at 5.14.14
Date: Fri, 22 Oct 2021 08:40:53 +0000
Message-ID: <139672.rc734348205@nixpkgs.nixlore.dev>
In-Reply-To: <139672.rc734072398@nixpkgs.nixlore.dev>
References: <139672@nixpkgs.nixlore.dev> <139672.rc734072398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139672#discussion_r734348205
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/documentation/linux-manual/default.nix b/pkgs/data/documentation/linux-manual/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "linux-manual";
> +  version = "5.15-rc6";
> +
> +  src = fetchurl {
> +    url = "https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/snapshot/linux-${version}.tar.gz";
> +    sha256 = "1lp3jqwsbd97k3bx4crs8rc2wssyaf0v8x4kl4zv7g7ww2kkg2ii";
> +  };

> Can we re-use the source code of some kernel? This would dedupe the source archive and also we don't need to update it extra.

Using the most recent stable kernel should solve the first part.

I am not yet familiar enough with Nix to integrate it with the Linux kernel derivations. I think that these manuals should be a separate derivation (as opposed to just another output of the kernel derivation) as they are not platform‐specific. I also believe that having up‐to‐date manuals is more important than the manuals being in sync with the local system kernel.

Is there a trivial or canonical way to inherit the version and source URL of the `linux` derivation?
