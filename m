From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-script-exporter: init at 1.2.0
Date: Fri, 04 Jun 2021 20:59:09 +0000
Message-ID: <125573.rc645846352@nixpkgs.nixlore.dev>
In-Reply-To: <125573.patch.d83bd16a2eab@nixpkgs.nixlore.dev>
References: <125573@nixpkgs.nixlore.dev> <125573.patch.d83bd16a2eab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125573#discussion_r645846352
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/script-exporter.nix b/pkgs/servers/monitoring/prometheus/script-exporter.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {

Please add something like `passthru.tests = { inherit (nixosTests.prometheus-exporters) script; };` here. That way, ofborg automatically runs the test when the package gets updated :)
