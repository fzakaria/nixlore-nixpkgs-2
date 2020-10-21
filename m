From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add mkEnabledOption
Date: Wed, 21 Oct 2020 00:35:06 +0000
Message-ID: <94983.c713218634@nixpkgs.nixlore.dev>
In-Reply-To: <94983@nixpkgs.nixlore.dev>
References: <94983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94983#issuecomment-713218634
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think introducing such a function doesn't add much benefit, since as previously stated, the same can be achieved with `mkEnableOption // { default = true; }`, which is imo easier to understand and also tells the reader "Watch out there is something enabled by default here". In addition, generally the default state of "enable" options should be `false`, not `true`. By introducing such a function we would encourage `true` defaults. And finally, `mkEnabledOption` is *very* easy to confuse with `mkEnableOption`, both during authoring and reviewing of modules. If at all, it would have to be named differently.

Overall, I'm rather opposed to this change.
