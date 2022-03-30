From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cupy: fix broken
Date: Wed, 30 Mar 2022 02:44:14 +0000
Message-ID: <166276.c1082562177@nixpkgs.nixlore.dev>
In-Reply-To: <166276@nixpkgs.nixlore.dev>
References: <166276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166276#issuecomment-1082562177
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, it's rather that we have checked https://github.com/NixOS/nixpkgs/pull/164338 un-thoroughly: we agreed to mark the new cudnn as broken for cudatoolkit_11_6 (it wasn't listed as supported on nvidia website), but we let the default cudnn cudnn_8_3_cudatoolkit_11 slip to still use that

Actually I think this was broken by upgrading cudatoolkit_11 to point to cudatoolkit_11_6 which never should've happened considering the version constraints on `cudnn`. When was this change made? I had no idea that cudatoolkit_11 had been bumped and @NixOS/cuda-maintainers wasn't tagged.

EDIT found the culprit: https://github.com/NixOS/nixpkgs/pull/165021.
