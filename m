From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GNOME Updates
Date: Thu, 10 Nov 2022 07:43:07 +0000
Message-ID: <199709.c1309892298@nixpkgs.nixlore.dev>
In-Reply-To: <199709@nixpkgs.nixlore.dev>
References: <199709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199709#issuecomment-1309892298
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `--print-errorlogs`:

So this is probably https://gitlab.gnome.org/GNOME/gnome-maps/-/issues/506, and https://gitlab.gnome.org/GNOME/gnome-maps/-/commit/bec3d2f26de1b3a8c8b7e603f6d6a46c853426fa should be the commit that can fix this

```
running tests
ninja: Entering directory `/build/gnome-maps-43.1/build'
ninja: no work to do.
 1/12 validate-desktop         OK              0.13s
 2/12 colorTest                OK              0.17s
 3/12 addressTest              OK              0.22s
 4/12 boundingBoxTest          OK              0.23s
 5/12 placeIconsTest           OK              0.22s
 6/12 placeZoomTest            OK              0.21s
 7/12 timeTest                 FAIL            0.21s   exit status 1
>>> LANG=en_US.utf8 MALLOC_PERTURB_=173 LC_ALL=en_US.utf8 /nix/store/yxhj6m4fnlxw69809niv9ddzrxpgybq9-gjs-1.74.1/bin/gjs tests/timeTest /build/gnome-maps-43.1/build/tests/test.src.gresource
 ✀  
stderr:
Gjs-Message: 07:32:12.658: JS LOG: program name: tests/timeTest
Gjs-Message: 07:32:12.660: JS LOG: ARG: /build/gnome-maps-43.1/build/tests/test.src.gresource

(timeTest:676): GLib-GIO-WARNING **: 07:32:12.675: Failed to create /homeless-shelter/.config/glib-2.0/settings: Permission denied

(timeTest:676): Gjs-Console-CRITICAL **: 07:32:12.715: Error: Expected 10:54 PM (string) but was 10:54?PM (string)
JsUnitException@resource:///org/gnome/gjs/modules/script/jsUnit.js:241:29
_assert@resource:///org/gnome/gjs/modules/script/jsUnit.js:79:11
assertEquals@resource:///org/gnome/gjs/modules/script/jsUnit.js:116:10
formatTimeWithTZOffsetTest@resource:///org/gnome/Maps/js/timeTest.js:38:12
@resource:///org/gnome/Maps/js/timeTest.js:58:1
```
