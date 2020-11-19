From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conftest: fix version command
Date: Thu, 19 Nov 2020 13:48:48 +0000
Message-ID: <99557.rc526899972@nixpkgs.nixlore.dev>
In-Reply-To: <99557.patch.94fd56594a65@nixpkgs.nixlore.dev>
References: <99557@nixpkgs.nixlore.dev> <99557.patch.94fd56594a65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99557#discussion_r526899972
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

Is it possible to document these? Using a long form would be ideal but if not just giving a couple of words each helps readers looking for something quickly.
