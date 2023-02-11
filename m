From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubeshark: init at 38.5
Date: Sat, 11 Feb 2023 21:30:23 +0000
Message-ID: <215481.rc1103699720@nixpkgs.nixlore.dev>
In-Reply-To: <215481.patch.0fcc1b8ef832@nixpkgs.nixlore.dev>
References: <215481@nixpkgs.nixlore.dev> <215481.patch.0fcc1b8ef832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215481#discussion_r1103699720
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubeshark/default.nix b/pkgs/applications/networking/cluster/kubeshark/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  ldflags = [
> +   "-s" "-w"
> +   "-X github.com/kubeshark/kubeshark/misc.GitCommitHash=${src.rev}"
> +   "-X github.com/kubeshark/kubeshark/misc.Branch=master"
> +   "-X github.com/kubeshark/kubeshark/misc.BuildTimestamp=0"
> +   "-X github.com/kubeshark/kubeshark/misc.Platform=unknown"
> +   "-X github.com/kubeshark/kubeshark/misc.Ver=${version}"
> +  ];

```suggestion
  ldflags = let t = "github.com/kubeshark/kubeshark"; in [
   "-s" "-w"
   "-X ${t}/misc.GitCommitHash=${src.rev}"
   "-X ${t}/misc.Branch=master"
   "-X ${t}/misc.BuildTimestamp=0"
   "-X ${t}/misc.Platform=unknown"
   "-X ${t}/misc.Ver=${version}"
  ];
```
