From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkminer: init at 2.8
Date: Thu, 15 Jun 2023 03:29:23 +0000
Message-ID: <237680.rc1230380749@nixpkgs.nixlore.dev>
In-Reply-To: <237680.rc1229561285@nixpkgs.nixlore.dev>
References: <237680@nixpkgs.nixlore.dev> <237680.rc1229561285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237680#discussion_r1230380749
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/networkminer/default.nix b/pkgs/tools/security/networkminer/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    msbuild /p:Configuration=Release NetworkMiner.sln
> +
> +    runHook postBuild
> +  '';

I could only get this to work with `msbuild` and not with the standard `dotnet build`. Maybe something to do with using mono?
