From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hikari: init at 2.0.0.dev124
Date: Sat, 20 May 2023 07:18:57 +0000
Message-ID: <232557.rc1199572679@nixpkgs.nixlore.dev>
In-Reply-To: <232557.patch.d32968e367e1@nixpkgs.nixlore.dev>
References: <232557@nixpkgs.nixlore.dev> <232557.patch.d32968e367e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232557#discussion_r1199572679
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hikari/default.nix b/pkgs/development/python-modules/hikari/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  version = "2.0.0.dev119";
> +
> +  src = fetchFromGitHub {
> +    owner = "hikari-py";
> +    repo = "hikari";
> +    rev = version;
> +    hash = "sha256-4uMY0NZaLxl52Wl471xQ6JqWWVW5QzMOyrXeVaZltfo=";
> +    leaveDotGit = true;

I have some doubts to use leaveDotGit, as it may break on changes upstream as the .git seems to be non deterministic (see https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-1140237191 ) . As far as I can see you are just setting an environment variable with the latest git Sha from the log.
I personally would try to "hardcore" that to the specific Sha of the version (and leave a comment that both need to be updated)
I haven't tested if there are other git commands involved in the build.
Btw: thanks for packaging this, i got an older version in a personal (private) flake and forgot to upstream that. 🙂 

Edit: the by far best solution would be to have an update script that updates the version and the Sha, I guess.
