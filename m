From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sptlrx: 0.2.0 -> 1.0.0
Date: Sun, 31 Jul 2022 14:17:40 +0000
Message-ID: <183942.rc933993929@nixpkgs.nixlore.dev>
In-Reply-To: <183942.patch.0b5ab92ee448@nixpkgs.nixlore.dev>
References: <183942@nixpkgs.nixlore.dev> <183942.patch.0b5ab92ee448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183942#discussion_r933993929
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sptlrx/default.nix b/pkgs/applications/audio/sptlrx/default.nix
> @@ -2,25 +2,23 @@
> [...]
>    ldflags = [ "-s" "-w" ];
>  
>    passthru = {
>      updateScript = nix-update-script { attrPath = pname; };
>      tests.version = testers.testVersion {
>        package = sptlrx;
> -      # TODO Wrong version in `0.2.0`. Has been fixed upstream.
> -      version = "v0.1.0";

Maybe you can try `version = "v${version}";`, testers.testVersion uses `grep -Fw` to look for version string (and ofborg says passthru.tests are failing)
