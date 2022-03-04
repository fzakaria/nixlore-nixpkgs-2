From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: remove dependency on wireguard-go
Date: Fri, 04 Mar 2022 20:08:53 +0000
Message-ID: <160951.c1059480620@nixpkgs.nixlore.dev>
In-Reply-To: <160951@nixpkgs.nixlore.dev>
References: <160951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160951#issuecomment-1059480620
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @a-m-joseph How does this affect your cross builds?

This PR started out with a much broader scope.  That scope has since been reduced, as requested [here](https://github.com/NixOS/nixpkgs/pull/160951#issuecomment-1046125687).  In its current reduced form the purpose of this PR is not related to cross-builds.

> As it stands it looks like the only thing this will do is break WireGuard support on Darwin?

Could you explain how it breaks wireguard on Darwin?

Also, could you explain why [this line](https://github.com/NixOS/nixpkgs/pull/160951/files#diff-72b3b0508b8d717e3d60af6320f2ce1575a3c8065b5de006f5fa115a2caf5edeL45) is in the `wireguard-tools/default.nix` expression rather than in the `wireguard-go/default.nix` expression?

Or perhaps `all-packages.nix` should have something like:

```nix
{
  # ...
  wireguard-kmod = if !stdenv.isDarwin then wireguard else wireguard-go;
  # ...
}
```

After some reading, it seems like Darwin lacks an in-kernel implementation of wireguard (bummer), and must use a userspace implementation instead.  If this is the reason for all of this, a comment explaining that that is what golang has to do with wireguard (which is written in C) would be helpful.  In any event, I still think the Darwin-related logic shouldn't be in `wireguard-tools`, since that is kernel/platform-independent part of wireguard.
