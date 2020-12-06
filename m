From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix pc files
Date: Sun, 06 Dec 2020 08:31:36 +0000
Message-ID: <106044.rc536987773@nixpkgs.nixlore.dev>
In-Reply-To: <106044.rc536980355@nixpkgs.nixlore.dev>
References: <106044@nixpkgs.nixlore.dev> <106044.rc536980355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106044#discussion_r536987773
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0019-Revert-pkg-config-prefix-is-not-really-configurable-.patch b/pkgs/os-specific/linux/systemd/0019-Revert-pkg-config-prefix-is-not-really-configurable-.patch
> @@ -0,0 +1,86 @@
> [...]
> +index 61ed7cb2da..5e189e6235 100644
> +--- a/src/libsystemd/sd-path/sd-path.c
> ++++ b/src/libsystemd/sd-path/sd-path.c
> +@@ -364,6 +364,8 @@ static int get_path(uint64_t type, char **buffer, const char **ret) {
> +                 *ret = ROOTPREFIX_NOSLASH "/lib/systemd/system-shutdown";
> +                 return 0;
> +
> ++        /* FIXME: systemd.pc uses ${prefix}, but CONF_PATHS_NULSTR doesn't.

Not sure what do with those lookup paths.
