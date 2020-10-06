From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbera: init at 1.6.1
Date: Tue, 06 Oct 2020 19:54:58 +0000
Message-ID: <93226.rc500558032@nixpkgs.nixlore.dev>
In-Reply-To: <93226.patch.dc19e3be0c38@nixpkgs.nixlore.dev>
References: <93226@nixpkgs.nixlore.dev> <93226.patch.dc19e3be0c38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93226#discussion_r500558032
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gerbera/default.nix b/pkgs/servers/gerbera/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  optionOnOff = option: if option then "on" else "off";
> +in stdenv.mkDerivation rec {
> +  pname = "gerbera";
> +  version = "1.6.1";
> +
> +  src = fetchFromGitHub {
> +    repo = pname;
> +    owner = pname;

I prefer to set `repo` and `owner` explicitly, since they do not necessarily change with `pname`. That's mostly an opinion though and there is no established standard, so you don't have to change it. Just wanted to mention it :)
