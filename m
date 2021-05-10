From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: 0.0.12 -> 0.0.16
Date: Mon, 10 May 2021 22:49:34 +0000
Message-ID: <122140.rc629731696@nixpkgs.nixlore.dev>
In-Reply-To: <122140.patch.f4b90cf6d0bf@nixpkgs.nixlore.dev>
References: <122140@nixpkgs.nixlore.dev> <122140.patch.f4b90cf6d0bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122140#discussion_r629731696
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/rpcs3/default.nix b/pkgs/misc/emulators/rpcs3/default.nix
> @@ -1,23 +1,26 @@
> [...]
> -    url = "https://github.com/RPCS3/rpcs3";
> -    rev = "v${majorVersion}";
> -    sha256 = "182rkmbnnlcfzam4bwas7lwv10vqiqvvaw3299a3hariacd7rq8x";
> +  src = fetchFromGitHub {
> +    owner = "RPCS3";
> +    repo = "rpcs3";
> +    rev = "a4f4b81e6b0c00f4c30f9f5f182e5fe56f9fb03c";
> +    fetchSubmodules = true;

Please devendor all their sub modules. We do not want to accidentally link against an old curl, ffmpeg and many others.
