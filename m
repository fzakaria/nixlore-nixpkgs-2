From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: 2020.3.304 -> 2021.1.1.52
Date: Tue, 23 Mar 2021 15:02:51 +0000
Message-ID: <117354.c804977090@nixpkgs.nixlore.dev>
In-Reply-To: <117354@nixpkgs.nixlore.dev>
References: <117354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117354#issuecomment-804977090
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If they are not patched then they are not usable on a nixos system.

This is incorrect. It's just that the burden to link those libraries moves to downstream derivations/users, which we do not want if we can avoid it. However, it's always been like this with the MKL derivation -- we can't patch it because because the license does not allow it.

However, in practice it is not a problem, because for the standard MKL threading options (sequential and OpenMP) do not have external dependencies outside libc. So, we can build downstream derivations such as numpy or PyTorch against MKL just fine.

The problematic runtimes are Thread Building Blocks (requires libhwloc and libstdc++) and SYCL (requires libsycl). However, I think it still useful to provide these as well, because they can be used by downstream users by linking the requisite libraries.
