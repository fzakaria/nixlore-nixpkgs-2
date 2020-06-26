From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itm-tools: init at 2019-11-15
Date: Fri, 26 Jun 2020 07:40:05 +0000
Message-ID: <91552.rc446019894@nixpkgs.nixlore.dev>
In-Reply-To: <91552@nixpkgs.nixlore.dev>
References: <91552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91552#discussion_r446019894
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/itmdump/itm-src.patch b/pkgs/development/tools/misc/itmdump/itm-src.patch
> @@ -0,0 +1,21 @@
> [...]
> +--- a/src/bin/itmdump.rs
> ++++ b/src/bin/itmdump.rs
> +@@ -128,13 +128,13 @@ fn run() -> Result<(), failure::Error> {
> +     // Unreachable.
> + }
> +
> +-fn open_read(matches: &ArgMatches) -> Result<Box<io::Read + 'static>, io::Error> {
> ++fn open_read(matches: &ArgMatches) -> Result<Box<dyn io::Read + 'static>, io::Error> {

I still do not understand why ``cargo install itm`` inside ``nix-shell -p cargo`` on nixos 20.03.2310.fb6c3a6831c completes successfully without this patch.
