From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tlsprofiler: init at 1.0
Date: Wed, 24 Jun 2020 08:35:56 +0000
Message-ID: <91380.rc444734709@nixpkgs.nixlore.dev>
In-Reply-To: <91380.rc444566834@nixpkgs.nixlore.dev>
References: <91380@nixpkgs.nixlore.dev> <91380.rc444566834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91380#discussion_r444734709
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tlsprofiler/default.nix b/pkgs/development/python-modules/tlsprofiler/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  };
> +
> +  patches = [ ./tlsprofiler-setup-requirements.patch ];
> +
> +  # Tests require Docker to set up web servers which serve a specific profile
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [ requests cryptography nasslTlsprofiler sslyzeTlsprofiler ];

Thanks for your review. I agree with your assessment that pinning these versions should be avoided; particularly, as it isn't unlikely that someone who uses `tlsprofiler` in their Python project might also use `sslyze`. I'd propose the following strategy:
1. Ask the authors of TLS Profiler if they think it is possible to make some efforts to merge their fork of Nassl/SSLyze with upstream. To that end, I've created an issue: https://github.com/danielfett/tlsprofiler/issues/6. If this works out, we could include a modified version of this PR without further problems, I guess.
2. If this won't happen for any reason, I'll modify the PR to include the application only (similar to `awscli`).
