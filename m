From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Sat, 14 Nov 2020 02:20:01 +0000
Message-ID: <89775.c727122776@nixpkgs.nixlore.dev>
In-Reply-To: <89775@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#issuecomment-727122776
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Appreciate it. I'm a bit new to this kind of nixpkgs contribution. I figured since people are (apparently) using this, it should be rebased against 20.09... but apparently that has implications I wasn't aware of.

@DerGuteMoritz Fixed that.

@jmorag 

```
$ ./querypackages.sh images
"images"."10"."google_apis"."armeabi-v7a": Google APIs ARM EABI v7a System Image
"images"."10"."google_apis"."x86": Google APIs Intel x86 Atom System Image
"images"."14"."default"."armeabi-v7a": ARM EABI v7a System Image
"images"."15"."google_apis"."armeabi-v7a": Google APIs ARM EABI v7a System Image
"images"."15"."google_apis"."x86": Google APIs Intel x86 Atom System Image
"images"."16"."google_apis"."armeabi-v7a": Google APIs ARM EABI v7a System Image
"images"."16"."google_apis"."x86": Google APIs Intel x86 Atom System Image
"images"."17"."google_apis"."armeabi-v7a": Google APIs ARM EABI v7a System Image
"images"."17"."google_apis"."x86": Google APIs Intel x86 Atom System Image
"images"."18"."google_apis"."armeabi-v7a": Google APIs ARM EABI v7a System Image
"images"."18"."google_apis"."x86": Google APIs Intel x86 Atom System Image
"images"."19"."google_apis"."armeabi-v7a": Google APIs ARM EABI v7a System Image
"images"."19"."google_apis"."x86": Google APIs Intel x86 Atom System Image
"images"."21"."google_apis"."armeabi-v7a": Google APIs ARM EABI v7a System Image
"images"."21"."google_apis"."x86": Google APIs Intel x86 Atom System Image
"images"."21"."google_apis"."x86_64": Google APIs Intel x86 Atom_64 System Image
"images"."22"."google_apis"."armeabi-v7a": Google APIs ARM EABI v7a System Image
"images"."22"."google_apis"."x86": Google APIs Intel x86 Atom System Image
"images"."22"."google_apis"."x86_64": Google APIs Intel x86 Atom_64 System Image
"images"."23"."google_apis"."armeabi-v7a": Google APIs ARM EABI v7a System Image
"images"."23"."google_apis"."x86": Google APIs Intel x86 Atom System Image
"images"."23"."google_apis"."x86_64": Google APIs Intel x86 Atom_64 System Image
"images"."24"."google_apis_playstore"."x86": Google Play Intel x86 Atom System Image
"images"."25"."google_apis_playstore"."x86": Google Play Intel x86 Atom System Image
"images"."26"."google_apis_playstore"."x86": Google Play Intel x86 Atom System Image
"images"."27"."google_apis_playstore"."x86": Google Play Intel x86 Atom System Image
"images"."28"."google_apis_playstore"."x86": Google Play Intel x86 Atom System Image
"images"."28"."google_apis_playstore"."x86_64": Google Play Intel x86 Atom_64 System Image
"images"."29"."google_apis_playstore"."x86": Google Play Intel x86 Atom System Image
"images"."29"."google_apis_playstore"."x86_64": Google Play Intel x86 Atom_64 System Image
"images"."30"."google_apis_playstore"."x86": Google Play Intel x86 Atom System Image
"images"."30"."google_apis_playstore"."x86_64": Google Play Intel x86 Atom_64 System Image
```

The most recent and most common one is "google_apis_playstore". I've updated compose-android-packages.nix to use it as a default. At a more fundamental level, I found another bug in mkrepo.rb - the image URLs were all wrong. Fixed that and your new shell.nix works.

Also rebased this (again) against master.
