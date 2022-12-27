From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolbox: init at 0.0.99.3
Date: Tue, 27 Dec 2022 20:25:28 +0000
Message-ID: <203904.rc1057897855@nixpkgs.nixlore.dev>
In-Reply-To: <203904.patch.d8c8e9abb733@nixpkgs.nixlore.dev>
References: <203904@nixpkgs.nixlore.dev> <203904.patch.d8c8e9abb733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203904#discussion_r1057897855
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/toolbox/default.nix b/pkgs/applications/virtualization/toolbox/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/containers/toolbox/pkg/version.currentVersion=${version}"
> +  ];
> +
> +  preCheck = "export PATH=$GOPATH/bin:$PATH";

```suggestion
  preCheck = ''
    export PATH=$GOPATH/bin:$PATH
  '';
```
