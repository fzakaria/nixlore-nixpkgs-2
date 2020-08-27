From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] charliecloud: 0.12 -> 0.18
Date: Thu, 27 Aug 2020 18:38:50 +0000
Message-ID: <95888.rc478619926@nixpkgs.nixlore.dev>
In-Reply-To: <95888.patch.1601ff7dd494@nixpkgs.nixlore.dev>
References: <95888@nixpkgs.nixlore.dev> <95888.patch.1601ff7dd494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95888#discussion_r478619926
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/charliecloud/default.nix b/pkgs/applications/virtualization/charliecloud/default.nix
> @@ -1,33 +1,48 @@
> [...]
> +  # please run the `test.sh` script from the build directory (where
> +  # the ./result link is created)
>    postInstall = ''
> -    mkdir -p $out/share/charliecloud
> -    mv $out/lib/charliecloud/examples $out/share/charliecloud
> -    mv $out/lib/charliecloud/test $out/share/charliecloud
> +    for file in $out/bin/* ; do \
> +      wrapProgram $file --prefix PATH : ${stdenv.lib.makeBinPath [ coreutils docker gnused gnutar gzip findutils ]}

```suggestion
      wrapProgram $file --prefix PATH : ${stdenv.lib.makeBinPath [ coreutils docker gnused gnutar gzip findutils sudo ]}
```
