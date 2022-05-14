From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't allow user paths in `linkFarm`
Date: Sat, 14 May 2022 17:20:54 +0000
Message-ID: <172569.c1126779482@nixpkgs.nixlore.dev>
In-Reply-To: <172569@nixpkgs.nixlore.dev>
References: <172569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172569#issuecomment-1126779482
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, this is copying to the store. I meant something like runCommand "whatever" {} "ln -s /etc/resolv.conf $out"

This will work fine. The result will be a store path (`/nix/store/...-whatever`) that is a link and a link to a link is ok.

I think I found the root cause of my issue, a string function that doesn't preserve the context:

```nix
pkgs.runCommand "whatever" {} "ln -s ${/etc/resolv.conf} $out"
```

With the command above, `resolv.conf` is copied into the store but with the command below, it's a link to the path outside the store:

```nix
pkgs.runCommand "whatever" {} "ln -s ${lib.escapeShellArg /etc/resolv.conf} $out"
```

`linkFarm` is implemented like this. Perhaps a better fix for my issue is to remove the `escapeShellArg` call ? A non-store path would not result in an error but would copy the target into the store. I think that's closer to what I expect.
