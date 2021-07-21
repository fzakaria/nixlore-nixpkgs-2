From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtscreen: unbreak
Date: Wed, 21 Jul 2021 23:14:06 +0000
Message-ID: <130989.rc674404225@nixpkgs.nixlore.dev>
In-Reply-To: <130989.patch.5871962ba579@nixpkgs.nixlore.dev>
References: <130989@nixpkgs.nixlore.dev> <130989.patch.5871962ba579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130989#discussion_r674404225
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/virtscreen/default.nix b/pkgs/tools/admin/virtscreen/default.nix
> @@ -24,11 +35,21 @@ python3Packages.buildPythonApplication rec {
> [...]
> +
> +  postPatch =
> +    let
> +      ext = stdenv.hostPlatform.extensions.sharedLibrary; in
> +    ''
> +      substituteInPlace virtscreen/__main__.py \
> +        --replace "'GL'" "'${libGL}/lib/libGL${ext}'" \
> +    '';

```suggestion
  postPatch = ''
    substituteInPlace virtscreen/__main__.py \
      --replace "'GL'" "'${libGL}/lib/libGL${stdenv.hostPlatform.extensions.sharedLibrary}'" \
  '';
```
