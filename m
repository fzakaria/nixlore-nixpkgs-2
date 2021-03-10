From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: disable flaky test
Date: Wed, 10 Mar 2021 23:47:31 +0000
Message-ID: <115847.r609275519@nixpkgs.nixlore.dev>
In-Reply-To: <115847@nixpkgs.nixlore.dev>
References: <115847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115847#pullrequestreview-609275519
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, this also caused the build of `gitFull` for the current `nixos-unstable` channel to fail but I couldn't reproduce it locally. So I can confirm that this test is flaky. On Hydra the subtest 48 failed (https://hydra.nixos.org/build/138380935/nixlog/1/tail - while in https://github.com/NixOS/nixpkgs/pull/115421#issuecomment-792978240 it was subtest 11) so it seems best to disable all of `t5319-multi-pack-index` (like you've already did).

Reviewed-by: primeos <primeos@users.noreply.github.com>
