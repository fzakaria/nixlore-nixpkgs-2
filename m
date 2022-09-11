From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: fix time.timeZone setting
Date: Sun, 11 Sep 2022 08:45:43 +0000
Message-ID: <190717.rc967787393@nixpkgs.nixlore.dev>
In-Reply-To: <190717@nixpkgs.nixlore.dev>
References: <190717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190717#discussion_r967787393
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/paperless.nix b/nixos/tests/paperless.nix
> @@ -4,6 +4,7 @@ import ./make-test-python.nix ({ lib, ... }: {
>  
>    nodes.machine = { pkgs, ... }: {
>      environment.systemPackages = with pkgs; [ imagemagick jq ];
> +    time.timeZone = "America/Los_Angeles";

This has no effect on the test outcome.
Either check that the timezone is picked up by paperless or remove this line (I'd prefer just removing it).
