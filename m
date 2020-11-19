From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conftest: fix version command
Date: Thu, 19 Nov 2020 16:24:32 +0000
Message-ID: <99557.rc527020750@nixpkgs.nixlore.dev>
In-Reply-To: <99557.rc526899972@nixpkgs.nixlore.dev>
References: <99557@nixpkgs.nixlore.dev> <99557.rc526899972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99557#discussion_r527020750
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/conftest/default.nix b/pkgs/development/tools/conftest/default.nix
> @@ -15,13 +15,25 @@ buildGoModule rec {
> [...]
> -    -ldflags=
> -        -X main.version=${version}
> -  '';
> +  buildFlagsArray = [
> +    "-ldflags="
> +    "-s"
> +    "-w"
> +    "-X github.com/open-policy-agent/conftest/internal/commands.version=${version}"

Yeah. Removing `-s` and `-w` makes sense, and removes two of the things to question. I honestly can't find out what `-X` is. I agree, `-ldflags` is obvious enough.
