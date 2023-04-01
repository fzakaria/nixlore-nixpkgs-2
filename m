From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.ydata-profiling: init at 4.8.3
Date: Sat, 01 Apr 2023 13:20:40 +0000
Message-ID: <224144.rc1155110621@nixpkgs.nixlore.dev>
In-Reply-To: <224144.rc1155106078@nixpkgs.nixlore.dev>
References: <224144@nixpkgs.nixlore.dev> <224144.rc1155106078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224144#discussion_r1155110621
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/visions/default.nix b/pkgs/development/python-modules/visions/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  version = "unstable-2022-09-30";
> +  disabled = pythonOlder "3.6";
> +
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    owner = "dylan-profiler";
> +    repo = pname;

Thanks for the suggestion, but I'd prefer to leave as is for now unless this guideline exists in the Nixpkgs manual somewhere -- the majority of my packages follow the current variable binding structure and I can't remember being challenged by reviewers.  (Also, I'd argue that they are semantically essentially the same, and the alternative `let nameOfThePackage = ...; in mkDerivation { pname = nameOfThePackage; src = fetchFromGitHub { repo = nameOfThePackage }` is worse here.
