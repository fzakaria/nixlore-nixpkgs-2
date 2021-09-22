From: "gfrascadorio" <gfrascadorio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleuthkit: add build for JNI libraries
Date: Wed, 22 Sep 2021 14:47:55 +0000
Message-ID: <138894.rc714022367@nixpkgs.nixlore.dev>
In-Reply-To: <138894.rc713707852@nixpkgs.nixlore.dev>
References: <138894@nixpkgs.nixlore.dev> <138894.rc713707852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138894#discussion_r714022367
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

I needed to split the build into two stages: an inner one that downloads a bunch of jars in a fixed-output derivation, and an outer stage that is, essentially, the previous package build. The inner's jars are needed for building the outer's JNIs.  The phases referenced above are for the inner/downloading stage. The default build mixes building/non-downloading operations with the download and would 'pollute' the fixed output.

In the 'outer' stage, I'm still using the 'default' (with some extra arguments) because by then I have the needed jars and at that point the default build will not re-download what it already has.
