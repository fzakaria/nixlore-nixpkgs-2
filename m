From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Fri, 28 May 2021 01:25:41 +0000
Message-ID: <123287.rc641101060@nixpkgs.nixlore.dev>
In-Reply-To: <123287.r670849006@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.r670849006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r641101060
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arcan/nosuid.patch b/pkgs/development/libraries/arcan/nosuid.patch
> @@ -0,0 +1,12 @@
> [...]
> +index d37b6a4..03dc4d0 100644
> +--- a/src/CMakeLists.txt
> ++++ b/src/CMakeLists.txt
> +@@ -802,7 +802,6 @@ else()
> + 		amsg("${CL_YEL}egl-dri+privsep${CL_RST}\t${CL_GRN}installing SUID${CL_RST}")
> + 		install(TARGETS arcan DESTINATION bin
> + 			PERMISSIONS
> +-				SETUID

Use this

```
postPatch = ''
   substituteInPlace --replace "SETUID" "" src/CMakeLists.txt
''; 
```

in the expression for arcan instead of a hard patch. For small and specific-to-Nixpkgs things it is better than maintain a potentially mutating patch.
