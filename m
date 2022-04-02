From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] graalvmXX-ce: new update script & init on aarch64-darwin
Date: Sat, 02 Apr 2022 11:30:42 +0000
Message-ID: <166537.rc841065525@nixpkgs.nixlore.dev>
In-Reply-To: <166537.rc841060720@nixpkgs.nixlore.dev>
References: <166537@nixpkgs.nixlore.dev> <166537.rc841060720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166537#discussion_r841065525
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/default.nix b/pkgs/development/compilers/graalvm/community-edition/default.nix
> @@ -1,17 +1,60 @@
> [...]
> +  /*
> +    Looks a bit ugly but makes version update in the update script using sed
> +    much easier
> +  */
> +  graalvm11-ce-release-version = "22.0.0.2";
> +  graalvm17-ce-release-version = "22.0.0.2";
> +  graalvm11-ce-dev-version = "22.2.0-dev-20220401_1942";
> +  graalvm17-ce-dev-version = "22.2.0-dev-20220401_1942";

Yes, but then the version replacement in the update script gets much more complex:

E.g I then need to use some awk or sed magic to find the graalvm11-ce line and replace the defaultVersion or version string exactly once and the same if the update script is invoked with graalvm17.

Alternatively, I could probably also do that version update using nix. I need to think about this.
