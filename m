From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tmpreaper: init at 1.6.17
Date: Mon, 27 Mar 2023 23:24:17 +0000
Message-ID: <223410.rc1149878194@nixpkgs.nixlore.dev>
In-Reply-To: <223410.patch.f6c840a8f229@nixpkgs.nixlore.dev>
References: <223410@nixpkgs.nixlore.dev> <223410.patch.f6c840a8f229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223410#discussion_r1149878194
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmpreaper/default.nix b/pkgs/tools/misc/tmpreaper/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +    sha256 = "1ca94d156eb68160ec9b6ed8b97d70fbee996de21437f0cf7d0c3b46709fecbc";
> +  };
> +
> +  meta = {
> +    platforms = [ "x86_64-darwin" "aarch64-darwin" ];
> +    homepage = "https://packages.debian.org/sid/tmpreaper";
> +    description = "Clean up files in directories based on their age";
> +    license = "GPL-2.0-only";

```suggestion
    license = lib.licenses.gpl2Only
```

This needs to match an attribute in [licenses.nix](https://github.com/NixOS/nixpkgs/blob/master/lib/licenses.nix).

You also need to add a maintainer. You can add yourself to maintainers/maintainer-list.nix in a commit is rebased before this commit. When rebasing, please also remove the (empty) merge commit.
