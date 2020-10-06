From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbera: init at 1.6.1
Date: Tue, 06 Oct 2020 08:49:33 +0000
Message-ID: <93226.rc500110412@nixpkgs.nixlore.dev>
In-Reply-To: <93226.patch.dc19e3be0c38@nixpkgs.nixlore.dev>
References: <93226@nixpkgs.nixlore.dev> <93226.patch.dc19e3be0c38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93226#discussion_r500110412
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gerbera/default.nix b/pkgs/servers/gerbera/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +with stdenv.lib;
> +let
> +  optionOnOff = option: if option then "on" else "off";
> +in stdenv.mkDerivation rec {
> +  pname = "gerbera";
> +  version = "1.5.0";
> +
> +  src = fetchgit {

`fetchFromGitHub` is generally preferred for GitHub repositories. I think its more efficient or something (since it fetches a shallow tarball instead of the git repository). I don't recall the exact reasoning though.
