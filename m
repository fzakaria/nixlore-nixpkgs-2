From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thin-provisioning-tools: 0.7.6 -> 0.9.0
Date: Sat, 27 Feb 2021 19:19:54 +0000
Message-ID: <96010.rc584177619@nixpkgs.nixlore.dev>
In-Reply-To: <96010.patch.881fc17243ed@nixpkgs.nixlore.dev>
References: <96010@nixpkgs.nixlore.dev> <96010.patch.881fc17243ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96010#discussion_r584177619
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/thin-provisioning-tools/default.nix b/pkgs/tools/misc/thin-provisioning-tools/default.nix
> @@ -1,33 +1,19 @@
> [...]
> -      # [1] http://pubs.opengroup.org/onlinepubs/9699919799/basedefs/limits.h.html
> -      # [2] http://www.openwall.com/lists/musl/2015/09/11/8
> -      url = "https://raw.githubusercontent.com/void-linux/void-packages/a0ece13ad7ab2aae760e09e41e0459bd999a3695/srcpkgs/thin-provisioning-tools/patches/musl.patch";
> -      sha256 = "1m8r3vhrnsy8drgs0svs3fgpi3mmxzdcqsv6bmvc0j52cvfqvhvy";
> -      extraPrefix = ""; # empty means add 'a/' and 'b/'
> -    })
> -  ];
> +  buildInputs = [ expat libaio boost binutils ];

Why is `binutils` needed? This makes this package target-sensative, i.e. varying the target platform while keeping build and host constant changes the hash.
