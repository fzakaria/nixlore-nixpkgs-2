From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdctl: 0.5.0 -> 0.6.0
Date: Fri, 19 Feb 2021 09:51:56 +0000
Message-ID: <113673.rc579059883@nixpkgs.nixlore.dev>
In-Reply-To: <113673.patch.1f1f14f523d6@nixpkgs.nixlore.dev>
References: <113673@nixpkgs.nixlore.dev> <113673.patch.1f1f14f523d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113673#discussion_r579059883
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nerdctl/default.nix b/pkgs/applications/networking/cluster/nerdctl/default.nix
> @@ -27,25 +22,39 @@ buildGoModule rec {
> [...]
> +    in
> +    [
> +      "-ldflags="
> +      "-w"
> +      "-s"
> +      "-X ${t}.Version=v${version}"
> +      "-X ${t}.Revision=<unknown>"
> +    ];

```suggestion
    [
      "-ldflags="
      "-w"
      "-s"
      "-X github.com/AkihiroSuda/nerdctl/pkg/version.Version=v${version}"
      "-X github.com/AkihiroSuda/nerdctl/pkg/version.Revision=<unknown>"
    ];
```
