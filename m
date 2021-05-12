From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Ansible 2.10
Date: Wed, 12 May 2021 15:18:52 +0000
Message-ID: <122670.rc631139185@nixpkgs.nixlore.dev>
In-Reply-To: <122670.patch.8112a19deb18@nixpkgs.nixlore.dev>
References: <122670@nixpkgs.nixlore.dev> <122670.patch.8112a19deb18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122670#discussion_r631139185
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible/base.nix b/pkgs/development/python-modules/ansible/base.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +  ];
> +
> +  propagatedBuildInputs = [
> +    # depend on ansible-collections instead of the other way around
> +    ansible-collections

Hm, the current way I structured this is that overrides need to be applied onto `ansible-collections`, to get the required packages for the relevant collections. I quickly checked, and ansible-collections has a bit over 100 dependencies, some of which we don't have packaged, so I went this route.

Now I wonder whether overriding is easy to accomplish for mere mortals. Feels like the easiest way now would be to use an overlay.
