From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] LuaJIT: 2.0.5-2022-09-13, 2.1.0-2022-10-04 -> 2.0.1693340858, 2.1.1693350652
Date: Tue, 12 Sep 2023 11:34:30 +0000
Message-ID: <252900.rc1322905068@nixpkgs.nixlore.dev>
In-Reply-To: <252900.patch.01901b6df5fa@nixpkgs.nixlore.dev>
References: <252900@nixpkgs.nixlore.dev> <252900.patch.01901b6df5fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252900#discussion_r1322905068
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
> @@ -50,6 +51,7 @@ let
>      ++ optional enableGDBJITSupport "-DLUAJIT_USE_GDBJIT"
>      ++ optional enableAPICheck "-DLUAJIT_USE_APICHECK"
>      ++ optional enableVMAssertions "-DLUAJIT_USE_ASSERT"
> +    ++ optional enableRegisterAllocationRandomization "-DLUAJIT_RANDOM_RA"
>      ++ optional deterministicStringIds "-DLUAJIT_SECURITY_STRID=0"

Instead of collecting more and more flags here we should refactor this and just allow passing in the options directly.
