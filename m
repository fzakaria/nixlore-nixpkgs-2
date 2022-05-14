From: "TWal" <TWal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashdeep: fix build (for ZHF)
Date: Sat, 14 May 2022 19:07:47 +0000
Message-ID: <173051.rc873064371@nixpkgs.nixlore.dev>
In-Reply-To: <173051.rc873061479@nixpkgs.nixlore.dev>
References: <173051@nixpkgs.nixlore.dev> <173051.rc873061479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173051#discussion_r873064371
X-GitHub-Login: TWal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/hashdeep/0000-fix-cpp-defect-report-1512.patch b/pkgs/tools/security/hashdeep/0000-fix-cpp-defect-report-1512.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/src/hash.cpp
> ++++ b/src/hash.cpp
> +@@ -279,7 +279,7 @@ void file_data_hasher_t::hash()
> + 		MAP_FILE|
> + #endif
> + 		MAP_SHARED,fd,0);
> +-	    if(fdht->base>0){		
> ++	    if(fdht->base){

You are right, for some reason when `mmap` fails, it doesn't return `NULL` but `(void*) -1`. I corrected the check to verify if it is different than `MAP_FAILED`, i.e. what the could should actually do.
