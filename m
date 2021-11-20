From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tlaplus: 1.7.0 -> 1.7.1 base upon released jar file
Date: Sat, 20 Nov 2021 18:26:11 +0000
Message-ID: <146648.rc753700777@nixpkgs.nixlore.dev>
In-Reply-To: <146648.patch.b5d3526bab47@nixpkgs.nixlore.dev>
References: <146648@nixpkgs.nixlore.dev> <146648.patch.b5d3526bab47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146648#discussion_r753700777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/tlaplus/default.nix b/pkgs/applications/science/logic/tlaplus/default.nix
> @@ -1,41 +1,37 @@
> [...]
>    };
>  
>    nativeBuildInputs = [ makeWrapper ];
> -  buildInputs = [ adoptopenjdk-bin ant ];
> +  buildInputs = [ adoptopenjdk-bin ];
>  
> -  buildPhase = "ant -f tlatools/org.lamport.tlatools/customBuild.xml compile dist";
> +  unpackPhase = ":";

```suggestion
  dontUnpack = true;
```
