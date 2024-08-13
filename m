From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: remove overuses of `with lib;`
Date: Tue, 13 Aug 2024 15:23:08 +0000
Message-ID: <208242.c2286522653@nixpkgs.nixlore.dev>
In-Reply-To: <208242@nixpkgs.nixlore.dev>
References: <208242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208242#issuecomment-2286522653
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > SuperSandro2000: The problem is not when with is used in meta where it is very local and only covering a few lines. I am completely against changing those treewide.
> 
> AndersonTorres: I am not happy with such uses because it is easy to extrapolate them. `with` should be regarded as an exception and not a rule.

Usage inside of meta is exactly where `with` shines.
```nix
{
  ...
  meta = with lib; {
    maintainers = with maintainers; [ many different people ];
    license = with licenses; [ mpl20 lgpl21Plus lgpl3Plus free ];
    ...
  };
}
```

also types
```nix
let inherit (lib) mkOption types; in
mkOption {
  # a proper example with submodules would demonstrate this **much** better, but _i am lazy._
  type = with types; listOf (coercedTo int toString str);
  description = ''My complicated submodule option'';
}
```

The meta section as well as mkOption types should be clear exceptions to the _"rule"_.
