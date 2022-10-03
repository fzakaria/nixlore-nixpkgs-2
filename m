From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] owofetch: init at 0.3.1
Date: Mon, 03 Oct 2022 13:18:04 +0000
Message-ID: <194070.rc985771426@nixpkgs.nixlore.dev>
In-Reply-To: <194070.patch.ace9a4895445@nixpkgs.nixlore.dev>
References: <194070@nixpkgs.nixlore.dev> <194070.patch.ace9a4895445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194070#discussion_r985771426
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/owofetch/default.nix b/pkgs/tools/misc/owofetch/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    owner = "netthier";
> +    repo = "owofetch-rs";
> +    rev = "v${version}";
> +    sha256 = "sha256-I8mzOUvm72KLLBumpgn9gNyx9FKvUrB4ze1iM1+OA18=";
> +  };
> +
> +  cargoSha256 = "sha256-rfN4QERs1H1G7ZZim//78vlxbYfU4Cx7SYYUz/QLKeU=";
> +

```suggestion
  buildInputs = lib.optionals stdenvNoCC.isDarwin [
    Foundation
    DiskArbitration
  ];
```
