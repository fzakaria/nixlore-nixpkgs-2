From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auth0-cli: init at 0.11.10
Date: Fri, 02 Sep 2022 19:45:33 +0000
Message-ID: <189335.rc961962315@nixpkgs.nixlore.dev>
In-Reply-To: <189335.patch.ba5e017463b2@nixpkgs.nixlore.dev>
References: <189335@nixpkgs.nixlore.dev> <189335.patch.ba5e017463b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189335#discussion_r961962315
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/auth0-cli/default.nix b/pkgs/tools/admin/auth0-cli/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-d9ZwK/LAZGgeagGsg3bGYnVykfQcCLUex0pe/PUCtkA=";
> +
> +  ldflags = [
> +    "-s" "-w"
> +    "-X github.com/auth0/auth0-cli/internal/buildinfo.Version=v${version}"
> +  ];

I would've also added [other](https://github.com/auth0/auth0-cli/blob/d445057ee353251019911f5ec73b89ed7d8cf79a/.goreleaser.yml#L15-L18) ldflags here as well. Although, quickly looking at the source code, only `Version` and `Revision` are actually used.

It can be done by setting `leaveDotGit` and extracting the actual commit revision, but to keep it simple, you can just put a mock one like so:
```suggestion
  ldflags = [
    "-s" "-w"
    "-X github.com/auth0/auth0-cli/internal/buildinfo.Version=v${version}"
    "-X github.com/auth0/auth0-cli/internal/buildinfo.Revision=0000000"
  ];
```
