From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: use a temporary file for reponse file
Date: Wed, 26 Jul 2023 01:16:27 +0000
Message-ID: <245282.c1650819252@nixpkgs.nixlore.dev>
In-Reply-To: <245282@nixpkgs.nixlore.dev>
References: <245282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245282#issuecomment-1650819252
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m going to open a PR to revert the `NIX_CC_USE_RESPONSE_FILE` logic in the stdenv. It turns out qtwebengine is failing to build even on new versions of macOS with 1 MiB `ARG_MAX`. This commit will still be needed by clang 16 and should provide compatibility for GCC should it ever need to use response files.
