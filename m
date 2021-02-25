From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: Add cargoTestFlags
Date: Thu, 25 Feb 2021 07:02:04 +0000
Message-ID: <114219.c785666265@nixpkgs.nixlore.dev>
In-Reply-To: <114219@nixpkgs.nixlore.dev>
References: <114219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114219#issuecomment-785666265
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well, this is weird, somehow the tests fail because of 
``` 
2021-02-24T15:27:40.4177910Z Failed to create server process: Cannot run program "/nix/store/svncy75zfszca0gs4qxppn7mfz2vm3q3-adoptopenjdk-hotspot-bin-14.0.2/bin/java": error=0, Failed to exec spawn helper: pid: 4725, exit value: 1
2021-02-24T15:27:40.4263557Z IOException caught during compilation: java.io.IOException: Cannot run program "/nix/store/svncy75zfszca0gs4qxppn7mfz2vm3q3-adoptopenjdk-hotspot-bin-14.0.2/bin/java": error=0, Failed to exec spawn helper: pid: 4725, exit value: 1
```

if i run `nix-build --option restrict-eval true pkgs/top-level/release.nix -A manual` locally on the staging branch, it works and exits with code 0...
can the test somehow be triggered again? or should i just close this PR and open a new one @danieldk ?
