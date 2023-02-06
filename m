From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metricbeat7: fix `passthru.tests`
Date: Mon, 06 Feb 2023 20:07:40 +0000
Message-ID: <214969.rc1097864881@nixpkgs.nixlore.dev>
In-Reply-To: <214969.patch.66444200f494@nixpkgs.nixlore.dev>
References: <214969@nixpkgs.nixlore.dev> <214969.patch.66444200f494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214969#discussion_r1097864881
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/logging/beats/7.x.nix b/pkgs/misc/logging/beats/7.x.nix
> @@ -36,10 +36,12 @@ rec {
>    metricbeat7 = beat "metricbeat" {
>      meta.description = "Lightweight shipper for metrics";
>      passthru.tests =
> -      assert metricbeat7.drvPath == nixosTests.elk.ELK-7.elkPackages.metricbeat.drvPath;
> -      {
> -        elk = nixosTests.elk.ELK-7;
> -      };
> +      lib.optionalAttrs config.allowUnfree (

Nice, thanks for the update!
