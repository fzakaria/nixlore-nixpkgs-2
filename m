From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maestral-qt: 1.1.0 -> 1.2.0
Date: Wed, 16 Sep 2020 20:01:53 +0000
Message-ID: <98113.rc489721646@nixpkgs.nixlore.dev>
In-Reply-To: <98113.rc489679531@nixpkgs.nixlore.dev>
References: <98113@nixpkgs.nixlore.dev> <98113.rc489679531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98113#discussion_r489721646
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbus-next/default.nix b/pkgs/development/python-modules/dbus-next/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "dbus_next";
> +    sha256 = "sha256-GxlCv/zIyaW9aDQlffInpV7ijgfdQT6tgt3SMRVlI2M=";
> +  };
> +
> +  doCheck = false;

I've manage to enable and fix the testing - mostly - by following the Makefile. Two test input files that are in the source dir are missing in the build dir (`test/data/messages.json` and `test/data/introspection.xml`). What is the correct Nix way to make sure they are present?
