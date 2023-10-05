From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: sent a warning and alias it to transmission_3
Date: Thu, 05 Oct 2023 08:45:04 +0000
Message-ID: <258058.c1748396912@nixpkgs.nixlore.dev>
In-Reply-To: <258058@nixpkgs.nixlore.dev>
References: <258058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258058#issuecomment-1748396912
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks @ThinkChaos for the ideas. I like them overall. As for:
> 
> > * deprecate `transmission` and push users towards `transmission_3` or `transsmission_4`, similar to Python 2/3.
> 
> Were you thinking of something like this in `aliases.nix`:
> 
> ```nix
> transmission = throw "Please instead of attribute `transmission`, use `transmission_3` or `transmission_4`";
> ```
> 
> vs:
> 
> ```nix
> transmission = lib.warn "The transmission attribute without version suffix is deprecated, please switch over to either transmission_4 or transmission_3. Note the release-notes mentioning upstream bugs." transmission_3;
> ```
> 
> Or simply (which would not make a difference for most users, unless aliases are disabled in their `nixpkgs.config`):
> 
> ```nix
> transmission = transmission_3;
> ```
> 
> I'd appreciate your vote on either of these options. Moreover, if you'd report that with 4.0.4, you don't experience the buggy behavior you observed with 4.0.3, that should affect this decision.

sorry for noise
but what does 

`transmission = lib.warn` evaluate to ? null ? eg what is output when you try to build it ?
