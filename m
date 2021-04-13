From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Sublime text 4
Date: Tue, 13 Apr 2021 21:49:54 +0000
Message-ID: <119351.rc612799394@nixpkgs.nixlore.dev>
In-Reply-To: <119351.patch.a762fa0b45d0@nixpkgs.nixlore.dev>
References: <119351@nixpkgs.nixlore.dev> <119351.patch.a762fa0b45d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119351#discussion_r612799394
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/sublime/4/common.nix b/pkgs/applications/editors/sublime/4/common.nix
> @@ -0,0 +1,157 @@
> [...]
> +  }.${stdenv.hostPlatform.system};
> +  arch = {
> +    "aarch64-linux" = "arm64";
> +    "x86_64-linux" = "x64";
> +  }.${stdenv.hostPlatform.system};
> +
> +  libPath = lib.makeLibraryPath [ xorg.libX11 glib libglvnd openssl gtk3 cairo pango ];
> +  redirects = [ "/usr/bin/pkexec=${pkexecPath}" ];

I kept the package updated in my pkgset:
https://github.com/jtojnar/nixfiles/blob/master/pkgs/sublime4/common.nix
It turned out that libredirect is more trouble than it is worth so I got rid of it:

https://github.com/jtojnar/nixfiles/commit/38c413abb6c24f8ad38d4cfc1f1e1994f8fc740d

https://github.com/sublimehq/sublime_text/issues/3502
