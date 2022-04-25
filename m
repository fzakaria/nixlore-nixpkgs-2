From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libroadrunner: init at 2.2.0
Date: Mon, 25 Apr 2022 13:22:13 +0000
Message-ID: <167701.rc857620412@nixpkgs.nixlore.dev>
In-Reply-To: <167701.rc855957242@nixpkgs.nixlore.dev>
References: <167701@nixpkgs.nixlore.dev> <167701.rc855957242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167701#discussion_r857620412
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libroadrunner/roadrunner-deps.nix b/pkgs/development/libraries/libroadrunner/roadrunner-deps.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pname = "libroadrunner-deps";
> +  version = "2.0.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "sys-bio";
> +    repo = pname;
> +    rev = "v${version}";
> +    fetchSubmodules = true;

its not that easy. The zlib used is out of date. I supsect the bzip2 and libxml2. Please only use the packages from https://github.com/sys-bio/libroadrunner-deps/blob/release/.gitmodules which are not in nixpkgs and cannot easily be packaged.
