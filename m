From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Thu, 03 Aug 2023 12:47:06 +0000
Message-ID: <222981.c1663922304@nixpkgs.nixlore.dev>
In-Reply-To: <222981@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#issuecomment-1663922304
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adrian-gierakowski @mohe2015 I think a shallow clone would be about the same as a GitHub tarball download, I don't think there's a better way for now. In stable Nix it would look like this:
```nix
fetchTarball "https://github.com/tweag/nixpkgs/tarball/file-sets"
# Or replace `file-sets` with a commit to pin it 
```

With [niv](https://github.com/nmattia/niv) it would be
```
niv add tweag/nixpkgs --branch=file-sets
```

And with experimental Flakes:
```nix
{
  inputs.nixpgksFilesets.url = "github:tweag/nixpkgs/file-sets";
}
```

And if you give it a try I'd be happy to hear any feedback you have, good or bad :D
