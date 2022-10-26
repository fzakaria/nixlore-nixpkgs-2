From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] merecat: init at 2.31
Date: Wed, 26 Oct 2022 03:14:57 +0000
Message-ID: <190325.rc1005171369@nixpkgs.nixlore.dev>
In-Reply-To: <190325.rc966271813@nixpkgs.nixlore.dev>
References: <190325@nixpkgs.nixlore.dev> <190325.rc966271813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190325#discussion_r1005171369
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/merecat/default.nix b/pkgs/servers/http/merecat/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "merecat";
> +  version = "2.31";
> +
> +  src = fetchzip {
> +    url = "ftp://ftp.troglobit.com/merecat/merecat-${version}.tar.xz";

> Aren't release tarballs preferred over repos when available?

Kind of. The specific fragment is here: https://nixos.org/manual/nixpkgs/stable/#sec-sources
`fetchFromGitHub` does the right thing and it doesn't actually clone the repo. It handles caching well too.

In this case I'd really rather use the github source, because:
- the project itself seems semi-abandonned with the site not working
- the only download link I see officially referred to (https://github.com/troglobit/merecat/blob/master/Dockerfile#L12) doesn't actually work
- ftp with multiple connections is still occasionally problematic behind corporate proxies

I'd rather follow:
> The general guideline is that you should package reproducible sources with a high degree of availability.

And point at github with better chances of longterm survival.
