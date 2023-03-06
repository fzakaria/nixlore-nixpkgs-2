From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build Electron from source
Date: Mon, 06 Mar 2023 13:01:03 +0000
Message-ID: <207766.c1456089342@nixpkgs.nixlore.dev>
In-Reply-To: <207766@nixpkgs.nixlore.dev>
References: <207766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207766#issuecomment-1456089342
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some work on the "generate a nix expression from the gclient DEPS file" option.

I have a version of the update script that recursively evaluates the DEPS files, and outputs the full dependency tree as a json.

Sadly, cipd (chromium infrastructure package deployment, one of the kind of dependencies that are described in the DEPS file besides git) works differently than I thought. Generally in cipd, a package plus tag/version is resolved to a package "instance" which is according to the documentation "a ZIP file with the package file contents", and the instance id is the zipfile hash. I thought the update script could resolve the package version to an instance (zipfile hash) and its download url and then generate a Nix fetchurl, _but_ the urls that the cipd registry hands out have an expiry date, so the cipd registry has to be queried for a fresh link each time a package is downloaded, _so_ we need a fetchcipd fetcher.
