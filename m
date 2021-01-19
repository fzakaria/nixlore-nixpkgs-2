From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] etebase-server: init at 0.7.0
Date: Tue, 19 Jan 2021 16:16:25 +0000
Message-ID: <104003.rc560300498@nixpkgs.nixlore.dev>
In-Reply-To: <104003.rc559859864@nixpkgs.nixlore.dev>
References: <104003@nixpkgs.nixlore.dev> <104003.rc559859864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104003#discussion_r560300498
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etebase/default.nix b/pkgs/servers/etebase/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    packageOverrides = self: super: {
> +      django = super.django_3;
> +    };
> +  };
> +in
> +  with py.pkgs;
> +
> +buildPythonPackage  rec {

So, I played with this a bit and I got an error when switching to `buildPythonAppliaction`, but then I found `toPythonApplication` used in `all-package.nix` and by using it I can keep `buildPythonPackage` but still remove the `wrapped.nix`.
