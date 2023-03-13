From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {cachix,hercules-ci}: remove no longer needed override and update passthru.nixPackage
Date: Mon, 13 Mar 2023 18:47:55 +0000
Message-ID: <221036.c1466742975@nixpkgs.nixlore.dev>
In-Reply-To: <221036@nixpkgs.nixlore.dev>
References: <221036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221036#issuecomment-1466742975
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cachix` builds fine. `hercules-ci-agent` on the other hand does not, it fails because its dependency `tomland` fails to build. This build error is not caused by this PR but rather by the current hackage/stackage update bump.

edit: I fixed the build of `tomland` for now by using `doJailbreak` on it. In its next release it will no longer be needed -> https://github.com/kowainik/tomland/commit/37f16460a6dfe4606d48b8b86c13635d409442cd. `hercules-ci-agent` now builds just fine.
cc. @roberth
