From: "whitequark" <whitequark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yosys should not be built with debug flags
Date: Mon, 08 Mar 2021 20:10:15 +0000
Message-ID: <114719.c793041334@nixpkgs.nixlore.dev>
In-Reply-To: <114719@nixpkgs.nixlore.dev>
References: <114719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114719#issuecomment-793041334
X-GitHub-Login: whitequark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a Yosys maintainer I would advise against disabling assertions, since this makes miscompilations off the beaten path significantly more likely. This is somewhat similar to the situation in LLVM, except that LLVM is routinely tested on a much larger set of inputs and is proportionally safer to run with assertions off (provided that the frontend emits legal code). Symbiflow-related issues that trigger assertion failures should be fixed in Symbiflow.

The fact that the optimization level is currently tied to presence of assertions is unfortunate but orthogonal.
