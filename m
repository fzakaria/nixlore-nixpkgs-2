From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timetrap: add shell completions
Date: Mon, 04 Sep 2023 21:41:47 +0000
Message-ID: <252783.c1705718195@nixpkgs.nixlore.dev>
In-Reply-To: <252783@nixpkgs.nixlore.dev>
References: <252783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252783#issuecomment-1705718195
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jerith666 the issue that prl-tools is provided as binary files which has hardcoded shell scripts. I did my best to reverse enginere it and to find some setup which works...
> 
> So, if you may avoid to touch it, I'll be very appricieted :) it was quite a challenge last time, and you may see that before I did it nix has lack of updated for years.

I can certainly appreciate that.  And I'm unable to test locally as I don't have a Parallels license or any Mac hardware.

I'm just not sure what Parallels Tools for Linux guests could possibly want with this obscure ruby time tracker!  :)

Ideally we would sever this dependency:

```diff
diff --git a/pkgs/os-specific/linux/prl-tools/default.nix b/pkgs/os-specific/linux/prl-tools/default.nix
index 7e5fca7a354b..b1dd9025a9c2 100644
--- a/pkgs/os-specific/linux/prl-tools/default.nix
+++ b/pkgs/os-specific/linux/prl-tools/default.nix
@@ -16,7 +16,6 @@
 , cups
 , gawk
 , netcat
-, timetrap
 , util-linux
 }:
 
@@ -30,7 +29,6 @@ let
     "${cups}/sbin"
     "${gawk}/bin"
     "${netcat}/bin"
-    "${timetrap}/bin"
     "${util-linux}/bin"
   ];
 in
```

At any rate, I can report that `linuxPackages_latest.prl-tools` and `linuxPackages_latest-libre.prl-tools` build cleanly for me at the tip of this PR's branch, while `linuxPackages_testing_bcachefs.prl-tools` fails in the same way at the tip of this PR's branch and its parent.  So I don't think anything that's happening here is making the situation any better or worse.
