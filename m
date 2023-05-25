From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loganalyzer: init at 23.5.1
Date: Thu, 25 May 2023 15:58:59 +0000
Message-ID: <232631.rc1205728113@nixpkgs.nixlore.dev>
In-Reply-To: <232631.rc1202287280@nixpkgs.nixlore.dev>
References: <232631@nixpkgs.nixlore.dev> <232631.rc1202287280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232631#discussion_r1205728113
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/loganalyzer/default.nix b/pkgs/development/tools/loganalyzer/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +stdenv.mkDerivation {
> +  inherit pname appname version;
> +
> +  src = fetchFromGitHub {
> +    owner = "pbek";
> +    repo = "loganalyzer";
> +    rev = "v${version}";
> +    fetchSubmodules = true;

> fetching submodules makes that src less reproducible over time.

so I can understand it better... is that really the case? all git submodules are each pinned to a commit hash of the included repo...
