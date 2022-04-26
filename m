From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abra: init at 0.4.1-alpha
Date: Tue, 26 Apr 2022 16:37:58 +0000
Message-ID: <170381.rc858933275@nixpkgs.nixlore.dev>
In-Reply-To: <170381.rc858486213@nixpkgs.nixlore.dev>
References: <170381@nixpkgs.nixlore.dev> <170381.rc858486213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170381#discussion_r858933275
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/coop-cloud/abra.nix b/pkgs/applications/networking/cluster/coop-cloud/abra.nix
> @@ -0,0 +1,26 @@
> [...]
> +buildGoModule rec {
> +  pname = "abra";
> +  version = "0.4.1-alpha";
> +  src = fetchFromGitea {
> +    domain = "git.coopcloud.tech";
> +    owner = "coop-cloud";
> +    repo = "abra";
> +    rev = "4ba15df9b702fdeec4cc2089a826da7ef69fd711";

The main issue is that the magic package auto-update bot won't be able to automatically update this package, since just bumping the version won't be enough. It looks like the git commit sha is optional, looking at the program source, and it's only being used in `--help` text and such. Unless you feel strongly, I have a weak preference for just dropping the hash and making the package maintenance easier and automatable.
