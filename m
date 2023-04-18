From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulsar: 1.103.0 -> 1.104.0
Date: Tue, 18 Apr 2023 23:22:24 +0000
Message-ID: <226616.rc1170658908@nixpkgs.nixlore.dev>
In-Reply-To: <226616.patch.20dde675235e@nixpkgs.nixlore.dev>
References: <226616@nixpkgs.nixlore.dev> <226616.patch.20dde675235e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226616#discussion_r1170658908
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pulsar/default.nix b/pkgs/applications/editors/pulsar/default.nix
> @@ -110,12 +114,26 @@ stdenv.mkDerivation rec {
> [...]
>      rm -f $dugite/git/libexec/git-core/git
>      ln -s ${git}/bin/git $dugite/git/libexec/git-core/git
> +
> +    # We have to patch a prebuilt binary in the asar archive
> +    # But asar complains because the node_gyp unpacked dependency uses a prebuilt Python3 itself
> +
> +    rm $opt/resources/app.asar.unpacked/node_modules/tree-sitter-bash/build/node_gyp_bins/python3
> +    ln -s ${python3}/bin/python3 $opt/resources/app.asar.unpacked/node_modules/tree-sitter-bash/build/node_gyp_bins/python3

```suggestion
    ln -s ${python3.interpreter} $opt/resources/app.asar.unpacked/node_modules/tree-sitter-bash/build/node_gyp_bins/python3
```
