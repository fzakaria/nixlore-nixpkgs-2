From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question on how to use fetchNuGet
Date: Tue, 22 Feb 2022 03:54:06 +0000
Message-ID: <127855.c1047400245@nixpkgs.nixlore.dev>
In-Reply-To: <127855@nixpkgs.nixlore.dev>
References: <127855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127855#issuecomment-1047400245
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this same issue just now, and I think I managed to figure out a solution:
```
postUnpack = ''
  chmod -R +r .
'';
```

This makes the unpacked directory have permission to read, thus letting it copy properly.
