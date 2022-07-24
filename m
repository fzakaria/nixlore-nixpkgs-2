From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various cross and gobject-introspection fixes
Date: Sun, 24 Jul 2022 17:51:14 +0000
Message-ID: <177538.c1193365158@nixpkgs.nixlore.dev>
In-Reply-To: <177538@nixpkgs.nixlore.dev>
References: <177538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177538#issuecomment-1193365158
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bisect claims [10362d7](https://github.com/NixOS/nixpkgs/commit/10362d728084d8810f6af2f8588b172e092b01e6) `librdf_raptor2: 2.0.15 -> unstable-2022-06-06` boroke a bunch of packages in `staging-next`. All have the same symptom: underlinked `liblrdf.so` library is not usable by it's final depends:

> I think `lrdf` library is linked incorrectly and is missing some `xml` library.

Possible fix (or workaround) is to enable shared libs by default. Proposed as: https://github.com/NixOS/nixpkgs/pull/182727
