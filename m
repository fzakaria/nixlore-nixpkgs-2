From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octoprint.python.pkgs.ender3v2tempfix: init at unstable-2021-04-27
Date: Sat, 04 Sep 2021 17:51:58 +0000
Message-ID: <136349.rc702310975@nixpkgs.nixlore.dev>
In-Reply-To: <136349.rc702267860@nixpkgs.nixlore.dev>
References: <136349@nixpkgs.nixlore.dev> <136349.rc702267860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136349#discussion_r702310975
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
> @@ -107,6 +107,24 @@ let
> [...]
> +        # Built-in dependency
> +        (
> +          self: super: {
> +            file-read-backwards = self.buildPythonPackage rec {
> +              pname = "file-read-backwards";
> +              version = "2.0.0";
> +
> +              src = pkgs.python38Packages.fetchPypi {

Maybe @mweinelt can confirm, but I was having trouble building some of the dependencies of octoprint on python 3.9. The change was made in https://github.com/NixOS/nixpkgs/commit/fe6d9366c9e5425ee828b8436870f18868cd3d23. Reverting that change (if possible/necessary) is not relevant to this PR.
