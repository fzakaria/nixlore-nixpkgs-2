From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] psst: 2022-10-13 -> 2023-05-13
Date: Mon, 15 May 2023 08:52:58 +0000
Message-ID: <231752.c1547449108@nixpkgs.nixlore.dev>
In-Reply-To: <231752@nixpkgs.nixlore.dev>
References: <231752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231752#issuecomment-1547449108
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hardcoding the commit in the patch file is not great

I suggest you don't patch that line and then do something like this:
```nix
{
  postPatch = ''
    substituteInPlace psst-core/src/lib.rs \
      --replace "git_version!()" '"${version}"'
  '';
}
```
