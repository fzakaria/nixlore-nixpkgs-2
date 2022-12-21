From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-monitored: init + nixos module
Date: Wed, 21 Dec 2022 14:56:25 +0000
Message-ID: <207108.rc1054481510@nixpkgs.nixlore.dev>
In-Reply-To: <207108@nixpkgs.nixlore.dev>
References: <207108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207108#discussion_r1054481510
X-GitHub-Login: infinisil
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

This matching based on the argument feels very brittle, especially since the new CLI isn't stable, and only a subset of commands can be piped to `nom`. A better approach imo would be to have tighter integration into Nix itself, e.g. by Nix supporting an `output-formatter` option where one can specify `nom` to be used.
