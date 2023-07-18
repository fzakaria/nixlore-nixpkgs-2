From: "osa1" <osa1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny: 0.10.0 -> 0.11.0
Date: Tue, 18 Jul 2023 08:11:05 +0000
Message-ID: <243860.rc1266398399@nixpkgs.nixlore.dev>
In-Reply-To: <243860.rc1266320755@nixpkgs.nixlore.dev>
References: <243860@nixpkgs.nixlore.dev> <243860.rc1266320755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243860#discussion_r1266398399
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

Thanks. It turns out the test fails with the `desktop-notifications` feature. I reported this as https://github.com/osa1/tiny/issues/407.
