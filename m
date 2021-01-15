From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Fri, 15 Jan 2021 07:21:03 +0000
Message-ID: <108562.c760704742@nixpkgs.nixlore.dev>
In-Reply-To: <108562@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#issuecomment-760704742
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixpkgs contribution manual states that tests should be run (if they don't take too long). An undocumented (in the manual) change to Octave was the introduction of a `pkg test` built-in function. The only requirement for this is that the package be **installed**.
An octave package is installed in the `build-env.nix` file, which becomes problematic. First, the `buildEnv` function doesn't have a `checkPhase` defined in its function definition. So, that means it will be part of the `postBuild` hook. Meaning, there must be a boolean value somewhere for an option to run tests. I have already determined the correct bash/octave code needed to run the tests for every package as well. However, I am not sure about how to inform the system which packages should be tested.
