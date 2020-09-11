From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: fix Darwin build
Date: Fri, 11 Sep 2020 07:04:51 +0000
Message-ID: <89674.rc486815851@nixpkgs.nixlore.dev>
In-Reply-To: <89674.rc481163710@nixpkgs.nixlore.dev>
References: <89674@nixpkgs.nixlore.dev> <89674.rc481163710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89674#discussion_r486815851
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -76,6 +77,13 @@ _EOF
>  
>      patchShebangs scripts
>  
> +    # On Darwin, use the Nix-provided libxml2 instead of the patched version

> it just keeps its own dependencies in its own tree

Yep.
> it builds them too

Nope, it is forced to use Nixpkgs dependencies:
https://github.com/NixOS/nixpkgs/blob/35521e4ea7a5bb471ce6b7286f5ce951b13a1027/pkgs/applications/video/handbrake/default.nix#L82-L83
dynamicaly linked deps from the store is a policy of Nixpkgs.

What to do further is the question.
