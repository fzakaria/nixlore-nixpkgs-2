From: "sinuscosinustan" <sinuscosinustan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerlab: init at version 0.32.1
Date: Thu, 13 Apr 2023 18:13:41 +0000
Message-ID: <196282.rc1165876406@nixpkgs.nixlore.dev>
In-Reply-To: <196282.patch.f2056c3861b7@nixpkgs.nixlore.dev>
References: <196282@nixpkgs.nixlore.dev> <196282.patch.f2056c3861b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196282#discussion_r1165876406
X-GitHub-Login: sinuscosinustan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/containerlab/default.nix b/pkgs/tools/virtualization/containerlab/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  vendorSha256 = "sha256-DfjhFznWlfT/IZwq+XLP6b6Zb0fv4hZgvdgCKggFUnc=";
> +  subPackages = [ "." ];
> +
> +  preBuild = ''
> +    sed -i -E 's|(version\s+\=\ )\"\0.0.0\"|\1"${version}"|g' cmd/version.go
> +    sed -i -E 's|(commit\s+\=\ )\"none\"|\1"v${version}"|g' cmd/version.go
> +  '';

Please use ldflags for this and build it as static binary.

```suggestion
  ldFlags = [
    "-s"
    "-w"
    "-X github.com/srl-labs/containerlab/cmd.version=${version}"
    "-X github.com/srl-labs/containerlab/cmd.commit=${version}"
    "-X github.com/srl-labs/containerlab/cmd.date=1970-01-01T00:00:00"
  ];
```
