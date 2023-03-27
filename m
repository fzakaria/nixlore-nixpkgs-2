From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tmpreaper: init at 1.6.17
Date: Mon, 27 Mar 2023 23:18:25 +0000
Message-ID: <223410.rc1149875364@nixpkgs.nixlore.dev>
In-Reply-To: <223410.patch.f6c840a8f229@nixpkgs.nixlore.dev>
References: <223410@nixpkgs.nixlore.dev> <223410.patch.f6c840a8f229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223410#discussion_r1149875364
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmpreaper/default.nix b/pkgs/tools/misc/tmpreaper/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  meta = {
> +    platforms = [ "x86_64-darwin" "aarch64-darwin" ];
> +    homepage = "https://packages.debian.org/sid/tmpreaper";
> +    description = "Clean up files in directories based on their age";
> +    license = "GPL-2.0-only";
> +  };
> +
> +  buildInputs = [ autoconf automake ];

I don't think these are needed. The source tarball already contains a suitable `configure` script.

Build tools usually should also go in nativeBuildInputs (when cross compiling, they have to have the architecture of the build machine, not the host machine). The default configure phase doesn't call these either, so this just does nothing.

The `buildInputs` should be above the meta attrs.
