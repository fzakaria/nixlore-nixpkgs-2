From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr_2: fix IlmImf test timeout
Date: Sun, 02 Jul 2023 09:17:58 +0000
Message-ID: <240660.c1616509723@nixpkgs.nixlore.dev>
In-Reply-To: <240660@nixpkgs.nixlore.dev>
References: <240660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240660#issuecomment-1616509723
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How would you increase the test timeout without introducing a patch?

ctest supports a custom timeout on its command line, and CMake supports passing custom arguments to ctest, so I think we could do something like `cmakeFlags = [ "-DCMAKE_CTEST_ARGUMENTS=--timeout=3600" ]`.  Haven't had a chance to test it.
