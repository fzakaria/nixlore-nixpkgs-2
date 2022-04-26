From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsNativeComp: nearly half native-compiled eln files for builtin libs are missing
Date: Tue, 26 Apr 2022 18:51:33 +0000
Message-ID: <170426.c1110138555@nixpkgs.nixlore.dev>
In-Reply-To: <170426@nixpkgs.nixlore.dev>
References: <170426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170426#issuecomment-1110138555
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ideally we'd run `make maintainer-clean`, which is the expected way of deleting such things (or perhaps even `make bootstrap`). But the tarball only has a `Makefile.in`, so we'd need to run `./configure`, then `make maintainer-clean`, then `./configure` again, which is super ugly. Hopefully deleting the `.elc` files the naïve way is enough?
