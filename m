From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmate-sh: init at 1.0.2
Date: Tue, 24 Jan 2023 07:39:18 +0000
Message-ID: <211819.rc1084896962@nixpkgs.nixlore.dev>
In-Reply-To: <211819.patch.5c01c6a97607@nixpkgs.nixlore.dev>
References: <211819@nixpkgs.nixlore.dev> <211819.patch.5c01c6a97607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211819#discussion_r1084896962
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rmate-sh/default.nix b/pkgs/tools/misc/rmate-sh/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-fmK6h9bqZ0zO3HWfZvPdYuZ6i/0HZ1CA3FUnkS+E9ns=";
> +  };
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    ${patsh}/bin/patsh -f rmate -s ${builtins.storeDir}

patsh should be added to nativeBuildInputs, that way cross compilation would automatically work.
