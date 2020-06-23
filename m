From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tlsprofiler: init at 1.0
Date: Tue, 23 Jun 2020 23:43:12 +0000
Message-ID: <91380.rc444566834@nixpkgs.nixlore.dev>
In-Reply-To: <91380.patch.077d3918a7ab@nixpkgs.nixlore.dev>
References: <91380@nixpkgs.nixlore.dev> <91380.patch.077d3918a7ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91380#discussion_r444566834
X-GitHub-Login: jonringer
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

if you just care about the application, you can pin packages like this, but we try to discourage introducing different version of available packages, as it incoherent package sets (python can only import one version of a library, so depending on which one is listed first, it will break the other)

for a package with pinned dependencies, you can look at `aws-cli`
