From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: remove modSha256
Date: Wed, 22 Jul 2020 04:33:53 +0000
Message-ID: <93513.rc458528385@nixpkgs.nixlore.dev>
In-Reply-To: <93513.rc458510736@nixpkgs.nixlore.dev>
References: <93513@nixpkgs.nixlore.dev> <93513.rc458510736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93513#discussion_r458528385
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/old.nix b/pkgs/development/go-modules/generic/old.nix
> @@ -1,229 +0,0 @@
> [...]
> -      cd "${modRoot}"
> -      runHook postConfigure
> -    '';
> -
> -    buildPhase = args.modBuildPhase or ''
> -      runHook preBuild
> -
> -      go mod download

Maybe I've misunderstood what you're proposing but I don't think the generated output of `download` is compatible with `-mod=vendor` so we'd need to work around it somehow which is basically what the original approach was doing?
