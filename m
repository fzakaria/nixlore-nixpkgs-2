From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-containerregistry: 0.4.1 -> 0.6.0
Date: Wed, 29 Sep 2021 22:09:10 +0000
Message-ID: <139947.rc718919230@nixpkgs.nixlore.dev>
In-Reply-To: <139947.patch.31f0e8fb2eed@nixpkgs.nixlore.dev>
References: <139947@nixpkgs.nixlore.dev> <139947.patch.31f0e8fb2eed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139947#discussion_r718919230
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/go-containerregistry/default.nix b/pkgs/development/tools/go-containerregistry/default.nix
> @@ -1,30 +1,38 @@
> [...]
> +
>    ldflags =
>      let t = "github.com/google/go-containerregistry"; in
>      [ "-s" "-w" "-X ${t}/cmd/crane/cmd.Version=v${version}" "-X ${t}/pkg/v1/remote/transport.Version=${version}" ];
>  
> +  postInstall = lib.concatStringsSep "\n" (
> +    builtins.map (bin: "mkdir -p \$${bin}/bin && mv $out/bin/${bin} \$${bin}/bin/ && ln -s \$${bin}/bin/${bin} $out/bin/") bins
> +  );

a bash for loop would be less complex to read IMO.
