From: "evenbrenden" <evenbrenden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sof-firmware: 1.4.2 -> 1.5.1
Date: Tue, 09 Jun 2020 18:34:53 +0000
Message-ID: <89957.c641496841@nixpkgs.nixlore.dev>
In-Reply-To: <89957@nixpkgs.nixlore.dev>
References: <89957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89957#issuecomment-641496841
X-GitHub-Login: evenbrenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.alsa-project.org/files/pub/misc/sof/ is deprecated and replaced by https://github.com/thesofproject/sof-bin. However, it's "(...) still very much WiP and may churn a little until things settle down", so I'm not sure about this change.

In the `stable-1.4.2` branch, there's a `go.sh` script that handles installation. The same file is not (yet) implemented in the `stable-1.5` branch, but as far as I can tell, the exact same script works with version 1.5. Therefore, I inlined the contents of the 1.4.2 script in the `installPhase` verbatim (except for the part that removes any old version). When the install script in the version 1.5 branch is updated, we could just call that instead. Or use our own - not sure what is preferred.
