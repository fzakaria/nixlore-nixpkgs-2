From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.google_cloud_asset: fix build, 2.0.0 -> 2.1.0
Date: Tue, 13 Oct 2020 17:44:06 +0000
Message-ID: <100009.rc504142053@nixpkgs.nixlore.dev>
In-Reply-To: <100009.rc501476919@nixpkgs.nixlore.dev>
References: <100009@nixpkgs.nixlore.dev> <100009.rc501476919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100009#discussion_r504142053
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google_cloud_org_policy/default.nix b/pkgs/development/python-modules/google_cloud_org_policy/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    sha256 = "0ncgcnbvmgqph54yh2pjx2hh82gnkhsrw5yirp4wlf7jclh6j9xh";
> +  };
> +
> +  disabled = pythonOlder "3.5";
> +
> +  propagatedBuildInputs = [ google_api_core ];
> +
> +  doCheck = false;

since it's meant to be used with a cloud platform, they might not work. But there should be a comment as to why that's the case.
