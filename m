From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nginx: reload less often?
Date: Thu, 16 Feb 2023 22:36:38 +0000
Message-ID: <216487.c1433816430@nixpkgs.nixlore.dev>
In-Reply-To: <216487@nixpkgs.nixlore.dev>
References: <216487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216487#issuecomment-1433816430
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I didn't have time to do a good answer today. I'll try get some testing done as soon as possible. A couple of key points pending further explanation:

- the reload service predates reloadServices by about a year
- the amount of service relations and in particular the ConditionPathExists prevent startup issues during config changes, and the test suite is designed to cover a lot of these
- a similar service exists for Httpd for the same reason
- Check out the history on #91121 for some insight and in particular the restructuring commit message.

I will say I appreciate the criticalness on the design and it may be possible to simplify now but there are so many edge cases wrt cert reloading that I'll have to be super careful not to forget any of them if it's removed in favour of reload services. Off the top of my head, config switching (as in nixos-rebuild) is definitely one big problem to solve for.
