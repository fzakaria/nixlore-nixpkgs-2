From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loganalyzer: init at 23.5.1
Date: Wed, 31 May 2023 14:14:09 +0000
Message-ID: <232631.rc1211790227@nixpkgs.nixlore.dev>
In-Reply-To: <232631.rc1202287280@nixpkgs.nixlore.dev>
References: <232631@nixpkgs.nixlore.dev> <232631.rc1202287280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232631#discussion_r1211790227
X-GitHub-Login: SuperSandro2000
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

> so I can understand it better... is that really the case? all git submodules are each pinned to a commit hash of the included repo...

Some metadata sometimes already changed over the past as it uses git to download the files rather than downloading the archive from github and then unzipping that. Generally it is fine and not as bad as leaveDotGit but it should be avoided if easily possible.

If you want, we can keep it for now though. If there was a compile time option to use a system package we shouldn't do that without a good reason.
