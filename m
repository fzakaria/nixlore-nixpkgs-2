From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use conditionals for all architecture dependent initrd modules
Date: Fri, 19 Nov 2021 01:09:19 +0000
Message-ID: <109280.c973636212@nixpkgs.nixlore.dev>
In-Reply-To: <109280@nixpkgs.nixlore.dev>
References: <109280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109280#issuecomment-973636212
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround [from here](https://github.com/NixOS/nixpkgs/issues/126755#issuecomment-869149243) (actually from @cleverca22):

``` nix
{
/* ... */
overlays = [
  (final: super: {
    makeModulesClosure = x:
      super.makeModulesClosure (x // { allowMissing = true; });
  })
];
/* ... */
}
```

Hopefully I'll find it quicker next time if I mention it here.
