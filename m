From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] not for merge: test if ofborg tests passthru.tests
Date: Sun, 18 Apr 2021 10:16:50 +0000
Message-ID: <119784.c821968349@nixpkgs.nixlore.dev>
In-Reply-To: <119784@nixpkgs.nixlore.dev>
References: <119784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119784#issuecomment-821968349
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bear in mind that this commit doesn't follow the CONTRIBUTING.md commit naming scheme, so ofborg won't actually start a build for this package.

IIRC the logic works something like if the eval-check-meta stage passes, then any packages which were changed in that and have a corresponding commit will have ${pkg} and ${pkg}.passthru.tests built for them.

(See e.g. https://github.com/NixOS/nixpkgs/pull/119781, where you can see that veracrypt, veracrypt.passthru.tests got triggered)
