From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add step-ca 0.15.5
Date: Wed, 25 Nov 2020 23:17:10 +0000
Message-ID: <102131.rc530689166@nixpkgs.nixlore.dev>
In-Reply-To: <102131.patch.9e88b956bfbd@nixpkgs.nixlore.dev>
References: <102131@nixpkgs.nixlore.dev> <102131.patch.9e88b956bfbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102131#discussion_r530689166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/step-ca/0.15.nix b/pkgs/tools/security/step-ca/0.15.nix
> @@ -0,0 +1,42 @@
> [...]
> +    rev = "v${version}";
> +  };
> +
> +  goPackagePath = "github.com/smallstep/certificates";
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    CGO_ENABLED=0 go build -v -o bin/step-ca -ldflags='-w -X "main.Version=${version}" -X "main.BuildTime=1969-12-31 23:59 UTC"' github.com/smallstep/certificates/cmd/step-ca

```suggestion
    CGO_ENABLED=0 go build -v -o bin/step-ca -ldflags='-w -X "main.Version=${version}" -X "main.BuildTime=1969-12-31 23:59 UTC"' github.com/smallstep/certificates/cmd/step-ca
    runHook postBuild
```
