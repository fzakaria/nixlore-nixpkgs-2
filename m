From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add mkEnabledOption
Date: Mon, 10 Aug 2020 09:46:31 +0000
Message-ID: <94983.c671260652@nixpkgs.nixlore.dev>
In-Reply-To: <94983@nixpkgs.nixlore.dev>
References: <94983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94983#issuecomment-671260652
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> openFirewall should really be false by default, because we want the user to know that they potentially open themselves to the network.

This is totally out of scope here, however I should note that `openFirewall` is usually `false` by default, the only exception is `sshd` where we really want to make sure that people don't lock themselves out. See also Graham's comment about this: https://github.com/NixOS/nixpkgs/pull/60124#issuecomment-485985431

> That's a possibility, though it does not set example to false which would make more sense

Is the `example` of an option of type `boolean` really *that* important though?

> So, like in those, the "disable" in mkDisableOption would not refer to the name of the option (eg. openFirewall, enforce, ...) but to its intent : to let the user disable something.

True, but all examples you mentioned can be used as equivalent to `enable`, however `disable` is the *opposite* and therefore unintuitive IMHO.
