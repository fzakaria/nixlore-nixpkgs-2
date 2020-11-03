From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_adwaita-qt:_dark_theme_for_Qt_applications_doesn=E2=80=99t_?= =?utf-8?q?work_on_NixOS_20.09?=
Date: Tue, 03 Nov 2020 06:49:28 +0000
Message-ID: <98009.c720937505@nixpkgs.nixlore.dev>
In-Reply-To: <98009@nixpkgs.nixlore.dev>
References: <98009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98009#issuecomment-720937505
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gnidorah Any ideas how to apply patch for a derivation made by `fetchTarball`?

I don't think you'd like to merge such a change to your nixpkgs fork or whatever - it will trigger rebuilds of a lot of other packages.

> vlc is still built with 5.14
> I suppose this should resolve issue for both Qt 5.14 and Qt 5.15 programs

That qt5.15.0 patch is worth trying, but please consider https://github.com/NixOS/nixpkgs/pull/102216 . 

OTH, the adwaita-qt patch is not a proper patch IMO. `adwaita-qt` should be `libsForQt5.adwaita` and `libsForQt514.adwaita` etc. Then, in the nixos module it should put both adwaita builds in the system path.
