From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: 0.0.12 -> 0.0.16
Date: Tue, 11 May 2021 02:20:07 +0000
Message-ID: <122140.rc629801395@nixpkgs.nixlore.dev>
In-Reply-To: <122140.rc629731696@nixpkgs.nixlore.dev>
References: <122140@nixpkgs.nixlore.dev> <122140.rc629731696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122140#discussion_r629801395
X-GitHub-Login: vs49688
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

Not possible without upstream changes. Most of this is handled by the `-DUSE_SYSTEM_*` options (except WolfSSL, obviously), however there's others for which there's no override. The build fails without `fetchSubmodules = true;`
