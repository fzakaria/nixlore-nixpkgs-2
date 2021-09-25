From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: azure-functions-core-tools unable to interface with azure
Date: Sat, 25 Sep 2021 17:40:35 +0000
Message-ID: <139102.c927157201@nixpkgs.nixlore.dev>
In-Reply-To: <139102@nixpkgs.nixlore.dev>
References: <139102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139102#issuecomment-927157201
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the culprit: https://github.com/Azure/azure-functions-core-tools/blob/dev/src/Azure.Functions.Cli/Common/CommandChecker.cs#L16

`/bin/bash` of course does not exist. When I manually link `/bin/bash` to where bash is located, things start working, but of course that's not a solution for nixos. This would just be a simple `patchPhase` with a `substituteInPlace`, but then I noticed the package in nixos does not compile from sources :(

Then I thought of trying to patch some binary file to change "/bin/bash\0" to "/bin/sh\0\0\0" (keep length the same).
However, I did not find any binary blobs in the zip that contain /bin/bash so it's probably encoded or compressed somehow into a binary blob.

So I think the only fix here is to build the package from source.

As a workaround, it might be possible to wrap `func` in some mount-namespace trick where it will find `/bin/bash`, but that sounds awfully hacky.
