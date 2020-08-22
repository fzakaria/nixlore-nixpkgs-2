From: "reidpr" <reidpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] charliecloud: 0.12 -> 0.18
Date: Sat, 22 Aug 2020 16:11:04 +0000
Message-ID: <95888.rc475105151@nixpkgs.nixlore.dev>
In-Reply-To: <95888.rc475091979@nixpkgs.nixlore.dev>
References: <95888@nixpkgs.nixlore.dev> <95888.rc475091979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95888#discussion_r475105151
X-GitHub-Login: reidpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/charliecloud/default.nix b/pkgs/applications/virtualization/charliecloud/default.nix
> @@ -1,35 +1,31 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "177rcf1klcxsp6x9cw75cmz3y2izgd1hvi1rb9vc6iz9qx1nmk3v";
> +    sha256 = "0x2kvp95ld0yii93z9i0k9sknfx7jkgy4rkw9l369fl7f73ghsiq";
>    };
>  
> -  buildInputs = [ python ];
> +  nativeBuildInputs = [ autoconf automake ];
> +  buildInputs = [ python docker buildah ];

A little background from upstream (please disregard if this inappropriate for your process):

Charliecloud can work with any image builder, and we have wrappers for three now: Docker, Buildah, and our internal builder `ch-grow`. Docker is the most mature, `ch-grow` is fully unprivileged and improving fast, and Buildah should work but is the least tested. Most users will probably be happy with only one of the three installed, if there's a way to express a "one of these three" dependency.

For `ch-grow`, you need Python 3, the `lark-parser` package, and the Requests package.

Python is also needed to build the documentation, using Sphinx.

Charliecloud does have a nice dependency report in the configure output now, which is also in our [install docs](https://hpc.github.io/charliecloud/install.html#dependencies).

Thanks for packaging Charliecloud!
