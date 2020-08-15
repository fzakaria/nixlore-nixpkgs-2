From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitoxide: init at 0.3.0
Date: Sat, 15 Aug 2020 12:01:40 +0000
Message-ID: <95418.rc470970340@nixpkgs.nixlore.dev>
In-Reply-To: <95418.patch.a2df21006f2c@nixpkgs.nixlore.dev>
References: <95418@nixpkgs.nixlore.dev> <95418.patch.a2df21006f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95418#discussion_r470970340
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitoxide/default.nix b/pkgs/applications/version-management/gitoxide/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  meta = with lib; {
> +    description =
> +      "A command-line application for interacting with git repositories";
> +    homepage = "https://github.com/Byron/gitoxide";
> +    # NOTE: the master branch is dual-licensed with APACHE but v0.3.0 is only MIT
> +    license = licenses.mit;
> +    maintainers = [ maintainers.syberant ];
> +    platforms = platforms.all;

You can omit this, as it's set by `buildRustPackage` to the appropriate setting for this case:

https://github.com/NixOS/nixpkgs/blob/6d0a85fe528e020eb7d8eb78d33ee87055c01c74/pkgs/build-support/rust/default.nix#L246
