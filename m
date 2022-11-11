From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vhd2vl: Fix executable name
Date: Fri, 11 Nov 2022 22:03:40 +0000
Message-ID: <177493.rc1020583760@nixpkgs.nixlore.dev>
In-Reply-To: <177493.patch.dba681b6e7e7@nixpkgs.nixlore.dev>
References: <177493@nixpkgs.nixlore.dev> <177493.patch.dba681b6e7e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177493#discussion_r1020583760
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/vhd2vl/test.patch b/pkgs/applications/science/electronics/vhd2vl/test.patch
> @@ -1,35 +0,0 @@
> [...]
> ---- a/translated_examples/withselect.v    1970-01-01 00:00:01.000000000 +0000
> -+++ a/temp/verilog/withselect.v   2022-05-11 03:44:43.193604945 +0000
> -@@ -33,7 +33,7 @@
> -     endcase
> -   end
> -
> --  assign code1[1:0] = a[6:5] ^ ({a[4],b[6]});
> -+  assign code1[1:0] = a[6:5] ^ {a[4],b[6]};

This broke the build: https://hydra.nixos.org/build/194376886/nixlog/3

The test harness has nondeterministic parenthesization.  We need to disable the tests (or drop the package).
