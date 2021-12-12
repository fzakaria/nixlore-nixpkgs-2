From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgui: init at 1.85
Date: Sun, 12 Dec 2021 21:52:48 +0000
Message-ID: <150453.rc767332994@nixpkgs.nixlore.dev>
In-Reply-To: <150453.rc767330786@nixpkgs.nixlore.dev>
References: <150453@nixpkgs.nixlore.dev> <150453.rc767330786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150453#discussion_r767332994
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/imgui/default.nix b/pkgs/development/libraries/imgui/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, lib, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {

> I think `rec` in here now might not be necessary is that correct?

If I remove the rec, it complains about version being undefined

> Otherwise I should clarify that avoiding recursion for making repo refer to pname is not against code style as far as I know. It would be just my personal preference.

I completely understand it, I just feel it is safer to use the direct name in case there are any changes on the repo name (because it is also called Dear Imgui).
