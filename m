From: "GustavoPeredo" <GustavoPeredo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preload: init at 0.6.4
Date: Thu, 24 Mar 2022 09:35:21 +0000
Message-ID: <141583.rc834101672@nixpkgs.nixlore.dev>
In-Reply-To: <141583.rc830203247@nixpkgs.nixlore.dev>
References: <141583@nixpkgs.nixlore.dev> <141583.rc830203247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141583#discussion_r834101672
X-GitHub-Login: GustavoPeredo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/preload/default.nix b/pkgs/misc/preload/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    "localstatedir=./discard" # discard the files and dirs, they're created in the module
> +  ];
> +
> +  postPatch = ''
> +    # "--logdir=/var/log/preload" failed with unknown option
> +    substituteInPlace configure.ac \
> +      --replace "logdir='\''${localstatedir}/log'" "logdir='\''${localstatedir}/log/preload'"
> +  '';

Were these formatting changes tested? I want to commit them, but had no time to test.
