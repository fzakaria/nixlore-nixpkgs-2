From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fritzing: 0.9.3b -> 0.9.4
Date: Mon, 21 Sep 2020 17:07:03 +0000
Message-ID: <98381.rc492215734@nixpkgs.nixlore.dev>
In-Reply-To: <98381.patch.9ca3de937b2b@nixpkgs.nixlore.dev>
References: <98381@nixpkgs.nixlore.dev> <98381.patch.9ca3de937b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98381#discussion_r492215734
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/fritzing/default.nix b/pkgs/applications/science/electronics/fritzing/default.nix
> @@ -1,41 +1,75 @@
> [...]
>    };
>  
> -  parts = fetchFromGitHub {
> -    owner = "fritzing";
> -    repo = "fritzing-parts";
> -    rev = version;
> -    sha256 = "1d2v8k7p176j0lczx4vx9n9gbg3vw09n2c4b6w0wj5wqmifywhc1";
> +  parts = fetchgit {

I switched to `fetchgit` because fritzing tries to access the git repository and extract the Sha from it. So, I thought it would need the .git folder at runtime, but then I chose to hardcore the Sha into the program as a string literal.

This means it could be switched back to `fetchFromGithub` again...
