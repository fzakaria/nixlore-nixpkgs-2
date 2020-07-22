From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: remove modSha256
Date: Wed, 22 Jul 2020 04:55:20 +0000
Message-ID: <93513.rc458533676@nixpkgs.nixlore.dev>
In-Reply-To: <93513.rc458510736@nixpkgs.nixlore.dev>
References: <93513@nixpkgs.nixlore.dev> <93513.rc458510736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93513#discussion_r458533676
X-GitHub-Login: marsam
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

> I don't think the generated output of download is compatible with -mod=vendor

oh, you are right! they aren't compatible. I thought `go mod download` could create a `vendor/`, sorry about the noise
