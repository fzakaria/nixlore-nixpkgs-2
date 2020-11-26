From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add python diagrams from GitHub
Date: Thu, 26 Nov 2020 20:53:03 +0000
Message-ID: <102060.rc531220997@nixpkgs.nixlore.dev>
In-Reply-To: <102060.patch.5e5a40b1ee0c@nixpkgs.nixlore.dev>
References: <102060@nixpkgs.nixlore.dev> <102060.patch.5e5a40b1ee0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102060#discussion_r531220997
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diagrams/default.nix b/pkgs/development/python-modules/diagrams/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1h5i9xb4fsmy81sznvqycxl712d9k695vznkpx2wm1ki7hvz86s8";
> +  };
> +
> +  preConfigure = ''
> +    sed -i "s@#!/bin/bash@$!/${bash}/bin/bash@" autogen.sh
> +    ./autogen.sh
> +  '';

```suggestion
  preConfigure = ''
    patchShebang autogen.sh
    ./autogen.sh
  '';
```
this should alsow work
