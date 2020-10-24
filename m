From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marker: init at 2020.04.04
Date: Sat, 24 Oct 2020 02:32:08 +0000
Message-ID: <100653.rc511265909@nixpkgs.nixlore.dev>
In-Reply-To: <100653.rc511188617@nixpkgs.nixlore.dev>
References: <100653@nixpkgs.nixlore.dev> <100653.rc511188617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100653#discussion_r511265909
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/marker/default.nix b/pkgs/applications/editors/marker/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pname = "marker";
> +  version = "2020.04.04";
> +
> +  src = fetchFromGitHub {
> +    owner = "fabiocolacio";
> +    repo = "Marker";
> +    rev = "${version}";
> +    fetchSubmodules = true;

Will keep as is then. Yes, you are right that it in general it would be better from a dependency management perspective to have this separate project in Nix as its own package. As you point out, the hardcoded build using the submodules sources is one reason for keeping it as is, and the other is that I do not think scidown is used in many other projects, but who knows, maybe it will be in the future (though there has not been much recent activity in the repository).
