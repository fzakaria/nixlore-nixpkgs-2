From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aacgain: 1.9.0 -> 2.0.0
Date: Fri, 02 Dec 2022 21:41:31 +0000
Message-ID: <203130.rc1038563860@nixpkgs.nixlore.dev>
In-Reply-To: <203130.rc1038511261@nixpkgs.nixlore.dev>
References: <203130@nixpkgs.nixlore.dev> <203130.rc1038511261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203130#discussion_r1038563860
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/aacgain/default.nix b/pkgs/applications/audio/aacgain/default.nix
> @@ -1,68 +1,36 @@
> [...]
> -    sha256 = "07hl432vsscqg01b6wr99qmsj4gbx0i02x4k565432y6zpfmaxm0";
> +  version = "2.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "dgilman";
> +    repo = pname;
> +    rev = version;
> +    fetchSubmodules = true;

I'm afraid using shared libraries in nixpkgs isn't trivial, as we have something like

```
#include "src/impl.h" //in mp4v2
```

everywhere in the source code. This also prevents dropping autotools.
