From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.{torch,torch-bin}: 2.0.1 -> 2.1.1
Date: Wed, 11 Oct 2023 20:27:37 +0000
Message-ID: <259068.c1758484183@nixpkgs.nixlore.dev>
In-Reply-To: <259068@nixpkgs.nixlore.dev>
References: <259068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259068#issuecomment-1758484183
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if this is the same thing, but I recently found that there was a change on master such that `pip` was no longer in the default `nativeBuildInputs` for `buildPythonPackage`. I haven't properly tracked down the root cause or even if that was the exact problem, but I suspect this might be related somehow.

Actually, `torch` has `fsspec` as a dependency since this version.
Adding it to `propagatedBuildInputs` solved this issue.
In the packages that needed that in their test, `setuptools` was trying to install `fsspec` through `pip`.
