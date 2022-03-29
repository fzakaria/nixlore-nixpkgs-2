From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracee: init at 0.7.0
Date: Tue, 29 Mar 2022 21:58:17 +0000
Message-ID: <163477.rc837943934@nixpkgs.nixlore.dev>
In-Reply-To: <163477.patch.e2917e019bd8@nixpkgs.nixlore.dev>
References: <163477@nixpkgs.nixlore.dev> <163477.patch.e2917e019bd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163477#discussion_r837943934
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tracee/default.nix b/pkgs/tools/security/tracee/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    mkdir path
> +    export PATH="$PATH:$PWD/path"
> +
> +    # the Makefile checks for git but we don't actually need it
> +    touch ./path/git; chmod +x ./path/git

We can just drop https://github.com/aquasecurity/tracee/blob/main/Makefile#L313=
