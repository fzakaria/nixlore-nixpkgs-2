From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ccls can't find standard headers
Date: Fri, 18 Jun 2021 16:52:44 +0000
Message-ID: <126936.c864163528@nixpkgs.nixlore.dev>
In-Reply-To: <126936@nixpkgs.nixlore.dev>
References: <126936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126936#issuecomment-864163528
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The path is derived from `clang -print-resource-dir` at CMake configure time.

Ah, this won't work, of course.

Our ccls wrapper just needs to add an additional option, namely `--init='{"clang": {"resourceDir": "/usr/local/clang/7.0.0"}}'` (with the right directory).
