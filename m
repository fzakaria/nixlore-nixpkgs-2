From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Thu, 26 Oct 2023 08:18:19 +0000
Message-ID: <257780.rc1372771930@nixpkgs.nixlore.dev>
In-Reply-To: <257780@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1372771930
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/derivation.nix b/pkgs/applications/misc/blender/derivation.nix
> @@ -0,0 +1,280 @@
> [...]
> +  blender-addons = fetchFromGitea {
> +    domain = "projects.blender.org";
> +    owner = "blender";
> +    repo = "blender-addons";
> +    rev = "v${version}";
> +    hash = hashes.addons;
> +
> +    postFetch = "patch -p3 -d $out < ${./draco-p2.patch}";

```suggestion
    postFetch = ''
      patch -p3 -d $out < ${./draco-p2.patch}
    '';
```
