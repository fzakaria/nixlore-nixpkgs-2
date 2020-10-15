From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-wide: rename nixos-rebuild to nixos-config
Date: Thu, 15 Oct 2020 13:02:45 +0000
Message-ID: <100578.c709309827@nixpkgs.nixlore.dev>
In-Reply-To: <100578@nixpkgs.nixlore.dev>
References: <100578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100578#issuecomment-709309827
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see #54188 realistically being adopted. It's trying to reach for perfection and opens a lot of rabbit holes. There is a reason why it's been open for 1.5 years.

`nixos-config` is essentially operating on the nixos configuration so semantically has a meaning. The system is being built from that configuration. What does `nixos-rebuild` mean?

Another example is `nixos-config edit` which also makes more sense.

What we could do in a future PR is introduce a `nixos` command dispatcher. This would allow to make all the commands more discoverable and introduce aliases. `nixos option`, `nixos version`, ... While still keeping backward-compatibility.
