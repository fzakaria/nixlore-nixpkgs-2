From: "gfrascadorio" <gfrascadorio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleuthkit: add build for JNI libraries
Date: Wed, 22 Sep 2021 16:31:57 +0000
Message-ID: <138894.rc714117634@nixpkgs.nixlore.dev>
In-Reply-To: <138894.rc713707852@nixpkgs.nixlore.dev>
References: <138894@nixpkgs.nixlore.dev> <138894.rc713707852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138894#discussion_r714117634
X-GitHub-Login: gfrascadorio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/sleuthkit/default.nix b/pkgs/tools/system/sleuthkit/default.nix
> @@ -1,9 +1,47 @@
> [...]
> +        owner = "sleuthkit";
> +        repo = "sleuthkit";
> +        rev = "${pname}-${version}";
> +        sha256 = "sha256:1dh06k8grrj3wcx3h9m490p69bw41dz6cv8j5j1drpldmv67k3ki";
> +    };
> +
> +    IVY_HOME = "/build/.ant";
> +    phases = "unpackPhase buildPhase installPhase";

I agree, leaving the autoreconfHook in the inner derivation was sloppy and I'll remove it. But configurePhase will still do a unnecessary configure (right?).  My thinking was that writing phases = "unpackPhase buildPhase installPhase" seems clear and avoids the issue that some future sleuthkit revision's 'invisible' configure will break things.
