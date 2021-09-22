From: "gfrascadorio" <gfrascadorio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleuthkit: add build for JNI libraries
Date: Wed, 22 Sep 2021 16:06:55 +0000
Message-ID: <138894.rc714096820@nixpkgs.nixlore.dev>
In-Reply-To: <138894.rc713707852@nixpkgs.nixlore.dev>
References: <138894@nixpkgs.nixlore.dev> <138894.rc713707852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138894#discussion_r714096820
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

Yes because the default phase list and phase declarations invoke the sleuthkit build process before the jars have been downloaded. Thus I had to override the three phase declarations (unpack build install) shown. I notice that if I leave the phase list itself (phase=..) alone, this build still works, but I think that is unsafe since it invokes configure/autoconf and possibly other steps that the inner stage is not using.  

Here are some options
a. do what I did:  phases = "unpackPhase buildPhase installPhase";
b. leave phases alone and set: configurePhase = "";
c. leave both phases and configurePhase alone and allow configure to do an unused bootstrap/autoconf/configure

Thoughts?
