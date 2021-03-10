From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: 2.66.4 -> 2.66.8
Date: Wed, 10 Mar 2021 14:28:54 +0000
Message-ID: <115436.c795494034@nixpkgs.nixlore.dev>
In-Reply-To: <115436@nixpkgs.nixlore.dev>
References: <115436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115436#issuecomment-795494034
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:

> [Overview of changes in GLib 2.66.5](https://ftp.gnome.org/pub/GNOME/sources/glib/2.66/glib-2.66.5.news)
> ==================================
> 
> * Fix some issues with handling over-long (invalid) input when parsing for `GDate` ([!1824](https://gitlab.gnome.org/GNOME/glib/merge_requests/1824))
> 
> * Don’t load GIO modules or parse other GIO environment variables when `AT_SECURE` is set (i.e. in a setuid/setgid/setcap process). GIO has always been documented as not being safe to use in privileged processes, but people persist in using it unsafely, so these changes should harden things against potential attacks at least a little. Unfortunately they break a couple of projects which were relying on reading `DBUS_SESSION_BUS_ADDRESS`, so GIO continues to read that for setgid/setcap (but not setuid) processes. This loophole will be closed in GLib 2.70 (see issue [#2316](https://gitlab.gnome.org/GNOME/glib/issues/2316)), which should give modules 6 months to change their behaviour. (Work by Simon McVittie and Philip Withnall) ([#2168](https://gitlab.gnome.org/GNOME/glib/issues/2168), [#2305](https://gitlab.gnome.org/GNOME/glib/issues/2305))
> 
> * Fix `g_spawn()` searching `PATH` when it wasn’t meant to (work by Simon McVittie and Thomas Haller) ([!1913](https://gitlab.gnome.org/GNOME/glib/merge_requests/1913))
> 
> * Bugs fixed:
>    - [#2168](https://gitlab.gnome.org/GNOME/glib/issues/2168) giomodule: Loads GIO modules even if setuid, etc.
>    - [#2210](https://gitlab.gnome.org/GNOME/glib/issues/2210) g_private_replace ordering issue
>    - [#2305](https://gitlab.gnome.org/GNOME/glib/issues/2305) GIO security hardening causing gnome-keyring to regress when session bus is provided by dbus-launch (dbus-x11)
>    - [!1820](https://gitlab.gnome.org/GNOME/glib/merge_requests/1820) gthread: Destroy value after replacing it in g_private_replace()
>    - [!1824](https://gitlab.gnome.org/GNOME/glib/merge_requests/1824) Backport [!1821](https://gitlab.gnome.org/GNOME/glib/merge_requests/1821) “gdate: Limit length of dates which can be parsed as valid” to glib-2-66
>    - [!1831](https://gitlab.gnome.org/GNOME/glib/merge_requests/1831) gdatetime.c: Fix MSVC builds for lack of NAN items
>    - [!1836](https://gitlab.gnome.org/GNOME/glib/merge_requests/1836) Backport [!1827](https://gitlab.gnome.org/GNOME/glib/merge_requests/1827) “Windows: fix FD_READ condition flag still set on recoverable UDP socket errors.” to glib-2-66
>    - [!1864](https://gitlab.gnome.org/GNOME/glib/merge_requests/1864) Backport [!1862](https://gitlab.gnome.org/GNOME/glib/merge_requests/1862) “gio: Ignore various environment variables when running as setuid” to glib-2-66
>    - [!1872](https://gitlab.gnome.org/GNOME/glib/merge_requests/1872) Backport [!1868](https://gitlab.gnome.org/GNOME/glib/merge_requests/1868) “gdesktopappinfo: Fix validation of XDG_CURRENT_DESKTOP” to glib-2-66
>    - [!1913](https://gitlab.gnome.org/GNOME/glib/merge_requests/1913) Backport [!1902](https://gitlab.gnome.org/GNOME/glib/merge_requests/1902) “spawn: Don't set a search path if we don't want to search PATH” to glib-2-66
>    - [!1922](https://gitlab.gnome.org/GNOME/glib/merge_requests/1922) Backport [!1920](https://gitlab.gnome.org/GNOME/glib/merge_requests/1920) “Resolve GDBus regressions in setcap/setgid programs” to glib-2-66
> 
> 
> 
> [Overview of changes in GLib 2.66.6](https://ftp.gnome.org/pub/GNOME/sources/glib/2.66/glib-2.66.6.news)
> ==================================
> 
> * Fix various instances within GLib where `g_memdup()` was vulnerable to a silent integer truncation and heap overflow problem (discovered by Kevin Backhouse, work by Philip Withnall) ([#2319](https://gitlab.gnome.org/GNOME/glib/issues/2319))
> 
> * Bugs fixed:
>    - [!1927](https://gitlab.gnome.org/GNOME/glib/merge_requests/1927) Backport [!1926](https://gitlab.gnome.org/GNOME/glib/merge_requests/1926) “Add g_memdup2()” to glib-2-66
> 
> 
> 
> [Overview of changes in GLib 2.66.7](https://ftp.gnome.org/pub/GNOME/sources/glib/2.66/glib-2.66.7.news)
> ==================================
> 
> * Fix various regressions caused by rushed security fixes in 2.66.6 (work by Simon McVittie and Jan Alexander Steffens) ([!1933](https://gitlab.gnome.org/GNOME/glib/merge_requests/1933), [!1943](https://gitlab.gnome.org/GNOME/glib/merge_requests/1943))
> 
> * Fix a silent integer truncation when calling `g_byte_array_new_take()` for byte arrays bigger than `G_MAXUINT` (work by Krzesimir Nowak) ([!1944](https://gitlab.gnome.org/GNOME/glib/merge_requests/1944))
> 
> * Disallow using currently-undefined D-Bus connection or server flags to prevent forward-compatibility problems with new security-sensitive flags likely to be released in GLib 2.68 (work by Simon McVittie) ([!1945](https://gitlab.gnome.org/GNOME/glib/merge_requests/1945))
> 
> * Bugs fixed:
>    - [!1933](https://gitlab.gnome.org/GNOME/glib/merge_requests/1933) [2.66] Fix regressions in 2.66.6 where negative gssize indicates strlen()
>    - [!1943](https://gitlab.gnome.org/GNOME/glib/merge_requests/1943) Backport [!1941](https://gitlab.gnome.org/GNOME/glib/merge_requests/1941) “gkeyfilesettingsbackend: Fix basename handling when group is unset” to glib-2-66
>    - [!1944](https://gitlab.gnome.org/GNOME/glib/merge_requests/1944) Backport [!1942](https://gitlab.gnome.org/GNOME/glib/merge_requests/1942) “gbytearray: Do not accept too large byte arrays” to glib-2-66
>    - [!1945](https://gitlab.gnome.org/GNOME/glib/merge_requests/1945) Backport [!1934](https://gitlab.gnome.org/GNOME/glib/merge_requests/1934) “gdbus: Reject attempts to set future connection or server flags” to glib-2-66
