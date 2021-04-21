From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sasquatch: 4.3 -> 4.4
Date: Wed, 21 Apr 2021 18:19:38 +0000
Message-ID: <119996.rc617778568@nixpkgs.nixlore.dev>
In-Reply-To: <119996.rc617125434@nixpkgs.nixlore.dev>
References: <119996@nixpkgs.nixlore.dev> <119996.rc617125434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119996#discussion_r617778568
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/sasquatch/default.nix b/pkgs/tools/filesystems/sasquatch/default.nix
> @@ -1,34 +1,45 @@
> [...]
> +      # NOTE: This uses my personal fork for now, until
> +      # https://github.com/devttys0/sasquatch/pull/40 is merged.
> +      # I, cole-h, will keep this fork available until that happens.
> +      owner = "cole-h";
> +      repo = "sasquatch";
> +      rev = "6edc54705454c6410469a9cb5bc58e412779731a";
> +      sha256 = "x+PuPYGD4Pd0fcJtlLWByGy/nggsmZkxwSXxJfPvUgo=";
> +    } + "/patches/patch0.txt";

As per `fetchPatch` documentation:

> Other fetcher functions allow you to add source code directly from a VCS such as subversion or git. These are mostly straightforward names based on the name of the command used with the VCS system.

i.e. can you explicitely have `owner`, `repo`, `rev` when using `fetchPatch`?
It's clearer in this form IMHO, and more convenient when updating...
