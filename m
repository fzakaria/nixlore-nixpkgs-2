From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigmod: init at 90
Date: Tue, 11 Jul 2023 17:55:33 +0000
Message-ID: <217229.rc1260087497@nixpkgs.nixlore.dev>
In-Reply-To: <217229.rc1259894553@nixpkgs.nixlore.dev>
References: <217229@nixpkgs.nixlore.dev> <217229.rc1259894553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217229#discussion_r1260087497
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/zigmod/tests/clap/default.nix b/pkgs/development/tools/zigmod/tests/clap/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +buildZigmodPackage {
> +  pname = "zigmod-clap-test";
> +  version = "1";
> +
> +  src = ./.;
> +
> +  lockFile = fetchurl {
> +    url = "file:///" + ./zigmod.lock;

No, it can be any scheme. I just use this one for the test. We separate updates of the package and the dependencies now, so the sources of lock and manifest files might be different. I imagine most of the time links to these files should be links to their blobs (contents of the file) from a specific commit.
