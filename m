From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] (k)vdo: init
Date: Sat, 14 May 2022 19:17:30 +0000
Message-ID: <154981.c1126797621@nixpkgs.nixlore.dev>
In-Reply-To: <154981@nixpkgs.nixlore.dev>
References: <154981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154981#issuecomment-1126797621
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouch, sorry about that. We should probably do that, yes. Not sure why I didn't do it like that in the first place.

Can you maybe open a PR for that? If not, I'll see if I can get around to it in the next few days.

Am 14. Mai 2022 16:14:33 MESZ schrieb Norbert Melzer ***@***.***>:
***@***.*** commented on this pull request.
>
>
>
>
>
>
>
>> @@ -0,0 +1,27 @@
>
>+{ system ? builtins.currentSystem
>
>+, config ? { }
>
>+, pkgs ? import ../../.. { inherit system config; }
>
>+, lib ? pkgs.lib
>
>+, kernelVersionsToTest ? [ "4.19" "5.4" "5.10" "5.15" "latest" ]
>
>+}:
>
>+
>
>+# For quickly running a test, the nixosTests.lvm2.lvm-thinpool-linux-latest attribute is recommended
>
>+let
>
>+  tests = let callTest = p: lib.flip (import p) { inherit system pkgs; }; in {
>
>+    thinpool = { test = callTest ./thinpool.nix; kernelFilter = lib.id; };
>
>+    # we would like to test all versions, but the kernel module currently does not compile against the other versions
>
>
>
>Can't we mark the kernel module as broken then for other kernel versions? Took me an hour to see my error…
>
>
>
>-- >
>Reply to this email directly or view it on GitHub:
>
>https://github.com/NixOS/nixpkgs/pull/154981#pullrequestreview-973020033
>
>You are receiving this because you authored the thread.
>
>
>
>Message ID: ***@***.***>
