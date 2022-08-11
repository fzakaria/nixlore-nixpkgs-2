From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] soundux: init at 0.2.7
Date: Thu, 11 Aug 2022 18:47:41 +0000
Message-ID: <185858.rc943818440@nixpkgs.nixlore.dev>
In-Reply-To: <185858.patch.28b3bd0395a5@nixpkgs.nixlore.dev>
References: <185858@nixpkgs.nixlore.dev> <185858.patch.28b3bd0395a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185858#discussion_r943818440
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundux/default.nix b/pkgs/applications/audio/soundux/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +  '';
> +
> +  # Somehow some of the install destination paths in the build system still
> +  # gets transformed to point to /var/empty/share, even though they are at least
> +  # relative to the nix output directory with our earlier patching.
> +  postInstall = ''
> +    mv "$out/var/empty/share" "$out"
> +    rmdir --ignore-fail-on-non-empty --parents "$out/var/empty"

```suggestion
    rm -rf "$out/var/empty"
```
