From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamermm: 1.10.0 -> unstable-2022-05-03
Date: Tue, 03 May 2022 15:56:42 +0000
Message-ID: <171274.rc863931218@nixpkgs.nixlore.dev>
In-Reply-To: <171274.rc863675811@nixpkgs.nixlore.dev>
References: <171274@nixpkgs.nixlore.dev> <171274.rc863675811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171274#discussion_r863931218
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/gstreamermm/default.nix b/pkgs/development/libraries/gstreamer/gstreamermm/default.nix
> @@ -1,26 +1,62 @@
> [...]
>  
> +  GMMPROC_DIR = "${glibmm}/lib/glibmm-2.4/proc";
> +  PERL = (perl.withPackages (p: [ p.XMLParser ])) + "/bin/perl";
> +
> +  # must run before autoreconfPhase
> +  postPatch = ''
> +    autoupdate
> +    sed -i '/^autoreconf /d' autogen.sh

`autoreconfHook` is preferred in nixpkgs
autoconf will set the wrong prefix

```
    Install Prefix:              /usr/local
```

which throws

```
mkdir: cannot create directory '/usr': Permission denied
```

and instead of fixing the prefix, i rather use autoreconfHook in the first place

autoupdate is suggested by configure
its just a warning, but should be fixed upstream

```
configure.ac:48: the top level
configure.ac:49: warning: The macro `AC_PROG_LIBTOOL' is obsolete.
configure.ac:49: You should run autoupdate.
```

diff from autoupdate is

```diff
diff --git a/configure.ac b/configure.ac
index d3ded32..4f144c4 100644
--- a/configure.ac
+++ b/configure.ac
@@ -15,10 +15,8 @@
 
 m4_define([GSTMM_VERSION], [1.10.0])
 
-AC_INIT([gstreamermm], [1.10.0],
-        [http://bugzilla.gnome.org/enter_bug.cgi?product=gstreamermm],
-        [gstreamermm], [http://www.gtkmm.org/])
-AC_PREREQ([2.59])
+AC_INIT([gstreamermm],[1.10.0],[http://bugzilla.gnome.org/enter_bug.cgi?product=gstreamermm],[gstreamermm],[http://www.gtkmm.org/])
+AC_PREREQ([2.71])
 
 AC_CONFIG_SRCDIR([gstreamer/gstreamermm.h])
 AC_CONFIG_AUX_DIR([build])
@@ -45,8 +43,11 @@ AC_PROG_CXX
 MM_AX_CXX_COMPILE_STDCXX_11([noext],[mandatory])
 
 AC_DISABLE_STATIC
-AC_LIBTOOL_WIN32_DLL
-AC_PROG_LIBTOOL
+AC_REQUIRE(AC_CANONICAL_HOST)_LT_SET_OPTION([LT_INIT],[win32-dll])
+m4_warn([obsolete],[AC_LIBTOOL_WIN32_DLL: Remove this warning and the call to _LT_SET_OPTION when you
+put the 'win32-dll' option into LT_INIT's first parameter.])
+
+LT_INIT
 
 # Check for m4 and sed which are used for plug-in .hg and .ccg file generation.
 AC_CHECK_PROGS([M4], [gm4 m4], [m4])

```
