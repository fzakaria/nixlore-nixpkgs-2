From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chart-testing: init at 3.4.0
Date: Fri, 06 Aug 2021 19:52:48 +0000
Message-ID: <132904.rc684471464@nixpkgs.nixlore.dev>
In-Reply-To: <132904@nixpkgs.nixlore.dev>
References: <132904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132904#discussion_r684471464
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/chart-testing.nix b/pkgs/applications/networking/cluster/helm/chart-testing.nix
> @@ -0,0 +1,41 @@
> [...]
> +    "-s"
> +    "-X github.com/helm/chart-testing/v3/ct/cmd.Version=${version}"
> +    "-X github.com/helm/chart-testing/v3/ct/cmd.GitCommit=${src.rev}"
> +    "-X github.com/helm/chart-testing/v3/ct/cmd.BuildDate=19700101-00:00:00"
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p $out/etc/ct

Not needed with install -D
