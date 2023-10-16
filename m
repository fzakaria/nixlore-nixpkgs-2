From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] php: add new Composer builder
Date: Mon, 16 Oct 2023 14:39:47 +0000
Message-ID: <248184.c1764628035@nixpkgs.nixlore.dev>
In-Reply-To: <248184@nixpkgs.nixlore.dev>
References: <248184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248184#issuecomment-1764628035
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol Regarding #237307 we wanted to execute unit and possibly integration tests as part of the derivation created via `buildComposerProject`. It seems that `checkPhase` is exposed, but PHPUnit tests have to run *after* `composer install`, which is in `installPhase`. Probably `buildComposerProject` should also expose `installCheckPhase`. We also checked some packages that use `buildComposerProject` and could not find one that actually runs tests. Happy to have your comment/explanation on how you thought that testing should be achieved with this `mkDerivation` wrapper. Thanks!
