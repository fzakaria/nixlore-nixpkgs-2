From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/inadyn: init
Date: Sat, 21 Oct 2023 20:42:04 +0000
Message-ID: <260962.c1773916950@nixpkgs.nixlore.dev>
In-Reply-To: <260962@nixpkgs.nixlore.dev>
References: <260962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260962#issuecomment-1773916950
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ahbk (replying in the main thread rather than a code review comment) your module is quite different from this one: it runs `inadyn` as a daemon rather than a timer (though reasonable minds could disagree on which is preferable), and is not RFC42 compatible. I also think `passwordFile` should be renamed as other modules use it purely as a file containing a password _only_ (rather than additional included config options).

An advantage of Nix to me is to minimise the context switching between different config formats, which is why I went through so much effort here to allow configuration purely in Nix. Though, I appreciate the resulting logic to render the config file is a bit involved.

I'll try to get some eyes on this to see if there's a consensus on which module is preferred.
