From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimUtils.buildVimPlugin: hard error if called without pname+version
Date: Wed, 05 Oct 2022 18:28:06 +0000
Message-ID: <194069.c1268793471@nixpkgs.nixlore.dev>
In-Reply-To: <194069@nixpkgs.nixlore.dev>
References: <194069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194069#issuecomment-1268793471
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having said all that, I'm still more in favor of just "always use `lib.getName`/`lib.getVersion`", because it feels odd to me that saying

```nix
buildVimPlugin {
  name = "foo";
  inherit src;
}
```

would produce a derivation with

```nix
{
  name = "foo";
  pname = "foo";
}
```

Perhaps there's precedent for this, for derivations synthesizing a `pname` when not otherwise provided, but if so I'm not aware of it.
