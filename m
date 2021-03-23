From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk: 2021.Q1.5 -> 2020.Q1.6
Date: Tue, 23 Mar 2021 11:57:13 +0000
Message-ID: <117334.rc599502258@nixpkgs.nixlore.dev>
In-Reply-To: <117334.rc599420465@nixpkgs.nixlore.dev>
References: <117334@nixpkgs.nixlore.dev> <117334.rc599420465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117334#discussion_r599502258
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/amdvlk/default.nix b/pkgs/development/libraries/amdvlk/default.nix
> @@ -21,13 +21,13 @@ let
> [...]
>    pname = "amdvlk";
> -  version = "2021.Q1.5";
> +  version = "2021.Q1.6";
>  
>    src = fetchRepoProject {
>      name = "${pname}-src";
>      manifest = "https://github.com/GPUOpen-Drivers/AMDVLK.git";
>      rev = "refs/tags/v-${version}";

Changing it to `"v-${version}"` fails:
```
Downloading manifest from https://github.com/GPUOpen-Drivers/AMDVLK.git
fatal: couldn't find remote ref refs/heads/v-2021.Q1.6
```

(note that this is `fetchRepoProject`, not `fetchFromGitHub` or something similar)
