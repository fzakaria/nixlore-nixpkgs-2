From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marker: init at 2020.04.04
Date: Sat, 24 Oct 2020 02:19:34 +0000
Message-ID: <100653.rc511259672@nixpkgs.nixlore.dev>
In-Reply-To: <100653.rc511188617@nixpkgs.nixlore.dev>
References: <100653@nixpkgs.nixlore.dev> <100653.rc511188617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100653#discussion_r511259672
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

Thank you for your review! Marker's `meson.build` is compiling it all together by explicitly listing all the source files in scidown as opposed to using scidown's build system and then linking after the fact. If I packaged scidown, we would need a pretty big patch for the `meson.build` file. But if you think it is worth it, I can look into it when I get a chance.
