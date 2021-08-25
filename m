From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers: drop writeC
Date: Wed, 25 Aug 2021 07:38:16 +0000
Message-ID: <135642.rc695481223@nixpkgs.nixlore.dev>
In-Reply-To: <135642.patch.982f46985e37@nixpkgs.nixlore.dev>
References: <135642@nixpkgs.nixlore.dev> <135642.patch.982f46985e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135642#discussion_r695481223
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/default.nix b/pkgs/build-support/writers/default.nix
> @@ -99,51 +99,6 @@ rec {
> [...]
> -  #      int main() {
> -  #        initscr();
> -  #        printw("Hello World !!!");
> -  #        refresh(); endwin();
> -  #        return 0;
> -  #      }
> -  #    ''
> -  writeC = name: {

I actually would implement this using `stdenv` with buildInputs and nativeBuildInputs rather than reinventing the wheel.
