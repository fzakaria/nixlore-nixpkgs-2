From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_netpbm:_10.89.1_=E2=86=92_10.91.2?=
Date: Thu, 15 Oct 2020 15:37:27 +0000
Message-ID: <97045.c709409690@nixpkgs.nixlore.dev>
In-Reply-To: <97045@nixpkgs.nixlore.dev>
References: <97045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97045#issuecomment-709409690
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar yeah I recently learned that `makeWrapper is set up wrong. it should use `targetPackages.runtimeShell` so we use `depsBuildBuild` vs `nativeBuildInputs` to control what shell is used. Instead people have been putting it in `buildInputs` to achieve the same result which isn't right when its only a build-time dep.

I should make an issue for this.
