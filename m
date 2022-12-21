From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-monitored: init + nixos module
Date: Wed, 21 Dec 2022 14:58:56 +0000
Message-ID: <207108.rc1054484310@nixpkgs.nixlore.dev>
In-Reply-To: <207108.rc1054481510@nixpkgs.nixlore.dev>
References: <207108@nixpkgs.nixlore.dev> <207108.rc1054481510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207108#discussion_r1054484310
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nix-monitored/monitored.cc b/pkgs/tools/nix/nix-monitored/monitored.cc
> @@ -0,0 +1,77 @@
> [...]
> +int main(int argc, char* argv[]) {
> +	std::string const path(std::string(PATH) + ":" + getenv("PATH"));
> +	setenv("PATH", path.c_str(), 1);
> +	if (!isatty(fileno(stderr)) || argc < 2) {
> +		execvp_array(argv);
> +	}
> +	std::string const verb(argv[1]);
> +	if (verb == "run") {

> This matching based on the argument feels very brittle

I agree; currently this doesn't even handle situations where the verb is in any location other than `argv[1]`; however, at least in my usage, this is already Good Enough™ to be a tangible improvement in UX.

In cases where verb matching fails, the wrapper just execs nix anyway.

> only a subset of commands can be piped to `nom`

`nom` pipes all input it doesn't understand to its output. So it is safe to pipe just about anything to it, without harm to functionality or UX.

> tighter integration into Nix itself

I welcome further developments in Nix CLI, but I'd not want perfect to be the enemy of good here. Having _something_ to help UX _today_ is already good progress, especially if it motivates further improvements such as what you suggest. I know a number of people who want this functionality today.

I'm personally committed to keeping this up up to date with upstream changes. When the time comes to retire this package, I'll be happy to remove unneeded code. :slightly_smiling_face:
