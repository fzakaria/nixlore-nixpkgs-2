From: "ianmjones" <ianmjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: fix loading libudev
Date: Thu, 15 Dec 2022 08:54:39 +0000
Message-ID: <205839.c1352740483@nixpkgs.nixlore.dev>
In-Reply-To: <205839@nixpkgs.nixlore.dev>
References: <205839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205839#issuecomment-1352740483
X-GitHub-Login: ianmjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies, after hearing that the problem I saw could not be reproduced, I did some investigation. I found that a change I'd made some time ago and forgotten about, that attempted to make the `op-ssh-sign` program in the `share/1password` directory of the package available on `PATH` was accidentally making the unwrapped `1password` binary in the same directory first on `PATH` too.

So there wasn't a problem with the wrapped version of 1password, I was accidentally using the unwrapped version. :facepalm: 

Sorry again.
