From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts-lgc-plus: init at 20201206-phase3
Date: Thu, 01 Dec 2022 22:04:07 +0000
Message-ID: <201951.c1334505418@nixpkgs.nixlore.dev>
In-Reply-To: <201951@nixpkgs.nixlore.dev>
References: <201951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201951#issuecomment-1334505418
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really see a value in adding a -uncommon package. If you want all Noto fonts, you can just install the regular noto-fonts package, and I don't see a use case where users want to install all fonts except these in -common.

The advantage of -uncommon is that the packages form a partition. So you either install common alone or common+uncommon and there are no duplicated fonts. With noto-fonts and noto-fonts-common packages there would be [around](https://freebsd.pkgs.org/13/freebsd-amd64/noto-basic-2.0_1.pkg.html) 1.26 MB compressed / 4.40 MB uncompressed of duplicated fonts. It's similar to how -extra does not include the main package, avoiding 62 megabytes of duplication.
