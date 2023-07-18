From: "osa1" <osa1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny: 0.10.0 -> 0.11.0
Date: Tue, 18 Jul 2023 07:00:07 +0000
Message-ID: <243860.rc1266320755@nixpkgs.nixlore.dev>
In-Reply-To: <243860.patch.523ef8787cfe@nixpkgs.nixlore.dev>
References: <243860@nixpkgs.nixlore.dev> <243860.patch.523ef8787cfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243860#discussion_r1266320755
X-GitHub-Login: osa1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/tiny/default.nix b/pkgs/applications/networking/irc/tiny/default.nix
> @@ -30,6 +32,11 @@ rustPlatform.buildRustPackage rec {
>  
>    buildFeatures = lib.optional notificationSupport "desktop-notifications";
>  
> +  checkFlags = [
> +    # flaky test
> +    "--skip=tests::config::parsing_tab_configs"

Why was this needed? There are no flaky tests in tiny, and this test is very simple, just parses a static `str` and checks the result. Source code for the test is [here](https://github.com/osa1/tiny/blob/master/crates/libtiny_tui/src/tests/config.rs).
