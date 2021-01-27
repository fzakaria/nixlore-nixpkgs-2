From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_sile:_0.10.12_=E2=86=92_0.10.13?=
Date: Wed, 27 Jan 2021 12:53:47 +0000
Message-ID: <105438.c768265593@nixpkgs.nixlore.dev>
In-Reply-To: <105438@nixpkgs.nixlore.dev>
References: <105438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105438#issuecomment-768265593
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So @alerque if you could find a way to make it easy for Nix to download all the necessary fonts, that would be great. Otherwise, we can mark it as broken for Darwin.

Thanks for the follow up on this @doronbehar. Sorry I've been AWOL‌ for a while. I got a bit buried by life and FOSS stuff got really patchy.

Just to clarify here, building from Git requires font downloads because the manual is not prebuilt in the Git repository (it would be a huge binary blob that updates on every commit). There already is a helper in the Makefile for downloading fonts, but you don't need it. The source tarballs have a prebuilt PDF manual in the package and don't need to download any fonts. 

What was really wrong here is that autoconf/automake should *not* be required by builds from the tarball. I don't quite understand what the resolution was here, but if there is still something in the source tarballs that requires autoconf I'd like to fix it.
