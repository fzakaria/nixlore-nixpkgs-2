From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdist: init at 7.0.0
Date: Wed, 04 Jan 2023 20:46:25 +0000
Message-ID: <209076.rc1061869191@nixpkgs.nixlore.dev>
In-Reply-To: <209076.patch.8d6777a94e2d@nixpkgs.nixlore.dev>
References: <209076@nixpkgs.nixlore.dev> <209076.patch.8d6777a94e2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209076#discussion_r1061869191
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/cdist/default.nix b/pkgs/tools/admin/cdist/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    export HOME=/tmp
> +  '';
> +
> +  # Test suite requires either non-chrooted environment or root.
> +  #
> +  # When "machine_type" explorer figures out that it is running inside
> +  # chroot, it assumes that it has enough privileges to escape it.
> +  doCheck = false;

Looks like that we could run `pythonImportsCheck`.
