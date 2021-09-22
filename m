From: "gfrascadorio" <gfrascadorio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleuthkit: add build for JNI libraries
Date: Wed, 22 Sep 2021 16:14:18 +0000
Message-ID: <138894.rc714103221@nixpkgs.nixlore.dev>
In-Reply-To: <138894.rc713708264@nixpkgs.nixlore.dev>
References: <138894@nixpkgs.nixlore.dev> <138894.rc713708264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138894#discussion_r714103221
X-GitHub-Login: gfrascadorio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/sleuthkit/default.nix b/pkgs/tools/system/sleuthkit/default.nix
> @@ -1,9 +1,47 @@
> [...]
> +    };
> +
> +    IVY_HOME = "/build/.ant";
> +    phases = "unpackPhase buildPhase installPhase";
> +
> +    buildPhase = ''
> +        pushd bindings/java
> +        ant retrieve-deps

I think the derivation's specification of 'rev' and 'sha256' in fetchFromGithub locks the deps to those specified in the build.xml(s) and the outputHash checks that those 'files' are unchanged.  This is the only way I know to do this in nix. Is there another way?
