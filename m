From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.8.4 -> 1.8.7
Date: Wed, 16 Nov 2022 13:39:41 +0000
Message-ID: <201441.rc1024007771@nixpkgs.nixlore.dev>
In-Reply-To: <201441.patch.054380645ea8@nixpkgs.nixlore.dev>
References: <201441@nixpkgs.nixlore.dev> <201441.patch.054380645ea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201441#discussion_r1024007771
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/0002-nixos-install-fwupdplugin-to-out.patch b/pkgs/os-specific/linux/firmware/fwupd/0002-nixos-install-fwupdplugin-to-out.patch
> @@ -0,0 +1,73 @@
> [...]
> + )
> +
> +@@ -300,7 +300,8 @@ if introspection.allowed()
> +       girtargets,
> +       fwupd_gir[0],
> +     ],
> +-    install: false
> ++    install: true,

Why do we still need to install this now that the library is internal:

https://github.com/fwupd/fwupd/commit/ec0496b47a93fb1a69449dbdd26b64452314ae71
