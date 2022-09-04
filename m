From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Sun, 04 Sep 2022 09:47:34 +0000
Message-ID: <189539.c1236300484@nixpkgs.nixlore.dev>
In-Reply-To: <189539@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#issuecomment-1236300484
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, there is a critical feature for helping debug FOD issues that we have in fetchYarnDeps, and I'd also like to see here:

Copy the package-lock.json to the FOD output.
In npmInstallHook, compare the package-lock.json from the cache FOD to the package-lock.json present in the working directory.
If it doesn't match, warn the user that they might have forgotten to update the FOD hash and don't even attempt to use the cache.
