From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] writeShellApplication: init
Date: Tue, 12 Oct 2021 23:27:37 +0000
Message-ID: <141400.rc727580866@nixpkgs.nixlore.dev>
In-Reply-To: <141400.rc727489591@nixpkgs.nixlore.dev>
References: <141400@nixpkgs.nixlore.dev> <141400.rc727489591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141400#discussion_r727580866
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -249,6 +249,51 @@ rec {
> [...]
> +      inherit name;
> +      executable = true;
> +      destination = "/bin/${name}";
> +      text = ''
> +        #!${runtimeShell}
> +        set -o errexit
> +        set -o nounset
> +        set -o pipefail

I prefer the long format for clarity, at least this way it's more obvious what each option does.
