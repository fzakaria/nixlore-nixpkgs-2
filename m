From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Thu, 06 Jul 2023 07:45:02 +0000
Message-ID: <201562.rc1254063828@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1054991863@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1054991863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1254063828
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  passthru.tests.osquery = nixosTests.osquery;
> +
> +  meta = with lib; {
> +    description = "SQL powered operating system instrumentation, monitoring, and analytics. The system controls table is not included as it does not presently compile with the Nixpkgs toolchain. For more information, refer to https://github.com/osquery/osquery/issues/7823";
> +    homepage = "https://osquery.io";
> +    license = licenses.bsd3;
> +    platforms = platforms.linux;

As discussed with @RaitoBezarius , let's start without darwin since this PR is enough complicated.
