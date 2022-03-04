From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib-bin: add support for python 3.10 and cudnn >=8.2
Date: Fri, 04 Mar 2022 10:50:52 +0000
Message-ID: <162703.rc819466969@nixpkgs.nixlore.dev>
In-Reply-To: <162703.patch.2ddeac059b7d@nixpkgs.nixlore.dev>
References: <162703@nixpkgs.nixlore.dev> <162703.patch.2ddeac059b7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162703#discussion_r819466969
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/bin.nix b/pkgs/development/python-modules/jaxlib/bin.nix
> @@ -24,50 +24,73 @@
> [...]
> +  pname = "jaxlib";
> +  inherit version;
> +  format = "wheel";
> +
> +  # At the time of writing (2022-03-03), there are releases for <=3.10.
> +  # Supporting all of them is a pain, so we focus on 3.9, the current nixpkgs
> +  # python3 version, and 3.10.
> +  disabled = !(pythonVersion == "3.9" || pythonVersion == "3.10");

pythonAtLeast and pythonOlder could also be used.
