From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper.sh, ld-wrapper.sh: unexpand @files
Date: Sun, 17 Sep 2023 05:26:25 +0000
Message-ID: <255496.c1722396465@nixpkgs.nixlore.dev>
In-Reply-To: <255496@nixpkgs.nixlore.dev>
References: <255496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255496#issuecomment-1722396465
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I should relinquish the build server I was using to do other work. `nixpkgs-review` built ~6000 derivations successfully in addition to the stdenv and all the reproducer inputs. ~20 failed.

The reproducer from https://github.com/NixOS/nixpkgs/issues/255359 still failed because `collect2` is still not `execve`ed by gcc/ld/something in a way that avoids ARG_MAX on linux.

I submitted a patch proposal in https://gcc.gnu.org/bugzilla/show_bug.cgi?id=86030. I verified it, in conjunction with this patch, used a response file when executing `ld` all the way in reproducer. Yet was _still_ thwarted by some machinery in the way `ld` executed `collect2`.

In any case I think this patch and the proposed gcc patch (with some appropriate review) are good steps in the right direction.
