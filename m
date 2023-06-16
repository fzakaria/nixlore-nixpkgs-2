From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: fetchgit -> fetchzip (git.kernel.org)
Date: Fri, 16 Jun 2023 13:25:19 +0000
Message-ID: <237920.rc1232250017@nixpkgs.nixlore.dev>
In-Reply-To: <237920.patch.bd4ed87d96c4@nixpkgs.nixlore.dev>
References: <237920@nixpkgs.nixlore.dev> <237920.patch.bd4ed87d96c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237920#discussion_r1232250017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuna/default.nix b/pkgs/os-specific/linux/tuna/default.nix
> @@ -16,13 +16,12 @@ buildPythonApplication rec {
> [...]
>    version = "0.15";
>  
> -  src = fetchgit {
> -    url = "https://git.kernel.org/pub/scm/utils/${pname}/${pname}.git";
> -    rev = "v${version}";
> -    sha256 = "sha256-lRHlbdCQ0NcjcWgLvCze67kN8NsK0f5RmKfPbkHhk78=";
> +  src = fetchzip {
> +    url = "https://git.kernel.org/pub/scm/utils/tuna/tuna.git/snapshot/tuna-v0.15.tar.gz";

Am I missing something or why are we not substituting the version number here?
