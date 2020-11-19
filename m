From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conftest: fix version command
Date: Thu, 19 Nov 2020 16:18:37 +0000
Message-ID: <99557.rc527016222@nixpkgs.nixlore.dev>
In-Reply-To: <99557.rc526899972@nixpkgs.nixlore.dev>
References: <99557@nixpkgs.nixlore.dev> <99557.rc526899972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99557#discussion_r527016222
X-GitHub-Login: 06kellyjac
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

I'm not sure it's worth documenting `buildFlagsArray`/`ldflags` as most people packaging know what they are and they're easy to look up in `ld` documentation. As the variable name says they're flags for `ld`.
Also there are many many many packages with almost identical inputs that aren't documented.

I wouldn't add a comment above `vendorSha256` explaining what it's for or add a comment for why there's `rec` in `buildGoModule rec {`

I'm happy to remove `-s` and `-w` though as now that I think about it they're not particularly necessary, it was mostly leftover from another derivation
