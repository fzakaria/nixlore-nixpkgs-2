From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Mon, 01 Feb 2021 20:01:25 +0000
Message-ID: <105439.c771119958@nixpkgs.nixlore.dev>
In-Reply-To: <105439@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#issuecomment-771119958
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This probably means that somewhere inside the bazel build, there are still some calls to the platform tools (xcrun somewhere?) instead of the nix provided clang, I guess.

Maybe, although the error message seen was slightly different in https://github.com/NixOS/nixpkgs/pull/106984#issuecomment-770278247
`error: thread-local storage is not supported for the current target`

Not sure if that is only due to the structure of the code in foo.cc though.

> I also have upgraded the build JDK used from 8 to 11; thinking that there's no good reason to build with a different JDK than what is used as the run JDK. Any objections if I also include this in this PR? (note, openjdk 8 is EOL in about a year anyways)

Sounds good to me as long as it doesn't introduce any problems with Darwin or Linux. This PR has a lot of changes already as it is.
