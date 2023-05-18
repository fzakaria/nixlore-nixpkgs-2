From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] darwin.stdenv: Update to LLVM 15 and clang to 15.0.7
Date: Thu, 18 May 2023 23:23:37 +0000
Message-ID: <229786.c1553775577@nixpkgs.nixlore.dev>
In-Reply-To: <229786@nixpkgs.nixlore.dev>
References: <229786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229786#issuecomment-1553775577
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Moving the environment variables to CF sounds like what #230870 does. I mention it in case you need similar hacks to disable the hook during stdenv building.

The original issue indicated it was done to avoid unwanted references between stages. I dropped `allowedRequisites` in favor of assertions in the reworked bootstrap. `allowedRequisites` and `disallowedRequisites` are now used only in the final stdenv, so that shouldn’t be an issue. This approach follows how the Linux stdenv is built.
