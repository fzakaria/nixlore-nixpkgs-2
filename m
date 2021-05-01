From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cloudsmith-cli: init at 0.26.0
Date: Sat, 01 May 2021 16:48:01 +0000
Message-ID: <121393.rc624534832@nixpkgs.nixlore.dev>
In-Reply-To: <121393.patch.aff937569f30@nixpkgs.nixlore.dev>
References: <121393@nixpkgs.nixlore.dev> <121393.patch.aff937569f30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121393#discussion_r624534832
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cloudsmith-api/default.nix b/pkgs/development/python-modules/cloudsmith-api/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, urllib3
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "cloudsmith-api";
> +  version = "0.54.15";
> +
> +  format = "wheel";

Would you be open to using the upstream git repo? https://github.com/cloudsmith-io/cloudsmith-api/tree/master/bindings/python/src .

Generally wheels are discouraged because we wouldn't have tests, and if there are any compiled extensions, it's usually easier to just build it from source than trying to patchelf everything.
