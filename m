From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ktop: init at 0.3.5
Date: Thu, 20 Apr 2023 08:16:20 +0000
Message-ID: <227199.rc1172240568@nixpkgs.nixlore.dev>
In-Reply-To: <227199.patch.67fcbcf33c93@nixpkgs.nixlore.dev>
References: <227199@nixpkgs.nixlore.dev> <227199.patch.67fcbcf33c93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227199#discussion_r1172240568
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/ktop/default.nix b/pkgs/applications/networking/cluster/ktop/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    owner = "vladimirvivien";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-nkIRVt2kqsE9QBYvvHmupohnzH+OBcwWwV16rMePw4I=";
> +  };
> +
> +  vendorHash = "sha256-IiAMmHOq69WMT2B1q9ZV2fGDnLr7AbRm1P7ACSde2FE=";
> +  ldflags = [ "-s" "-w" ];

Upstream sets the version using ldflags. (See https://github.com/vladimirvivien/ktop/blob/cb3a80f1ea70c6fbc1207c2b2340314aa19962b8/.goreleaser.yml#L34)

We should probably do the same here.

Upstream also sets the commit sha, but we don't have immediate access to that here so setting the version should be fine enough.

```suggestion
  ldflags = [ "-s" "-w" "-X github.com/vladimirvivien/ktop/buildinfo.Version=v${version}" ];
```
