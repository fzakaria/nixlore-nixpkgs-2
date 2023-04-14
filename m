From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: append $ORIGIN to Runpaths
Date: Fri, 14 Apr 2023 10:27:07 +0000
Message-ID: <226038.c1508294401@nixpkgs.nixlore.dev>
In-Reply-To: <226038@nixpkgs.nixlore.dev>
References: <226038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226038#issuecomment-1508294401
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I actually came up with a argument for expanding ORIGIN over the night: if we do make a copy of libnvrtc.so and it contains $ORIGIN, we have to remember to copy libnvrtc-builtins.so as well. If we had expanded $ORIGIN into the respective absolute path, the copied .so's runpath would've signaled an explicit dependency on "something in the old directory"

This is valid, but why would you copy that somewhere else ? And again, this PR only improves the packaging, it does not make it perfect. And that is fine. Thank you for fixing the dependencies, that is already a big improvement.

> Oh, and also I didn't update appendRunpaths to autoPatchelfAppendRunpaths yet. I'll try to quickly open a follow-up when I get to the lab

Oops :-). Ping me on the updated PR. And if you do not find time to do it, it is also fine. It's not like this is worse than `runtimeDependencies` ;-).
