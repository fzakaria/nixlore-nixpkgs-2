From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clarify that nixos-rebuild's --target-host doesn't cause cross compilation
Date: Sat, 02 Apr 2022 20:26:39 +0000
Message-ID: <166838.c1086716828@nixpkgs.nixlore.dev>
In-Reply-To: <166838@nixpkgs.nixlore.dev>
References: <166838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166838#issuecomment-1086716828
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay! That is valuable output! Yes, I agree that it's trying to use an `x86_64` binary on an `i686`. A workaround fix for that concrete issue would be to change the shebang line into `#!/usr/bin/env perl`, which would (hopefully) find the correct perl to use at runtime.

However, that's probably not the best solution. The shebang line is specified in [nixos/modules/system/activation/switch-to-configuration.pl] as `#! @perl@/bin/perl`, which is in [nixos/modules/system/activation/top-level.nix] then rewritten by a call to `substituteAll` so that `@perl@` gets replaced by the path to whatever perl package which is currently in evaluation scope.

I hope that people who are more familiar with cross compilation can use this information to devise a good fix :-)
