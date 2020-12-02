From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ytt: init at 0.30.0
Date: Wed, 02 Dec 2020 08:58:50 +0000
Message-ID: <105071.rc533996842@nixpkgs.nixlore.dev>
In-Reply-To: <105071.rc533983483@nixpkgs.nixlore.dev>
References: <105071@nixpkgs.nixlore.dev> <105071.rc533983483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105071#discussion_r533996842
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ytt/default.nix b/pkgs/development/tools/ytt/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  # extracted from /hack/test-unit.sh
> +  checkPhase = ''
> +    go test "$(go list ./... | grep -v yaml.v2)"
> +  '';
> +
> +  preFixup = ''
> +    rm $out/bin/ytt-lambda-website

Even without this change I get:

```
running tests
cannot find package "." in:
        /private/tmp/nix-build-ytt-0.30.0.drv-0/source/cmd/ytt
github.com/k14s/ytt/cmd/ytt-lambda-website
github.com/k14s/ytt/pkg/cmd
github.com/k14s/ytt/pkg/cmd/core
github.com/k14s/ytt/pkg/cmd/template
github.com/k14s/ytt/pkg/filepos
github.com/k14s/ytt/pkg/files
github.com/k14s/ytt/pkg/orderedmap
github.com/k14s/ytt/pkg/structmeta
github.com/k14s/ytt/pkg/template
github.com/k14s/ytt/pkg/template/core
github.com/k14s/ytt/pkg/texttemplate
github.com/k14s/ytt/pkg/version
github.com/k14s/ytt/pkg/website
github.com/k14s/ytt/pkg/workspace
github.com/k14s/ytt/pkg/yamlfmt
github.com/k14s/ytt/pkg/yamlmeta
github.com/k14s/ytt/pkg/yamltemplate
github.com/k14s/ytt/pkg/yttlibrary
github.com/k14s/ytt/pkg/yttlibrary/overlay
```
