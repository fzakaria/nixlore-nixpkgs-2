From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nix: factor out common.nix
Date: Fri, 28 Jan 2022 17:10:44 +0000
Message-ID: <156663.c1024430227@nixpkgs.nixlore.dev>
In-Reply-To: <156663@nixpkgs.nixlore.dev>
References: <156663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156663#issuecomment-1024430227
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This also breaks simple overlays when nixUnstable was used. Now you need to append it to nixVersions.

The alternative was to keep having to update the list of maintained Nix versions in three places on every bump which is a PITA. 

We could make a `nix_unstable` top-level attr again that alised `nixVersions.unstable` which would make the case of wanting to override `nix_unstable` more ergonomic, but would do nothing for the other `nix_X_Y` variants. 

Another idea to make the use-case easier is to call `makeExtensible` on `nixVersions` which would let you write

```nix
_: prev: {
  nixVersions = prev.nixVersions.extend(_: super: {
    unstable = super.unstable.overrideAttrs (_: { });
  });
}
```

Which IMO is a bit better.
