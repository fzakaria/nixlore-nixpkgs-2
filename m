From: "j0lol" <j0lol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2_net: 2.0.1 -> 2.2.0
Date: Mon, 26 Dec 2022 01:45:51 +0000
Message-ID: <207572.c1364799035@nixpkgs.nixlore.dev>
In-Reply-To: <207572@nixpkgs.nixlore.dev>
References: <207572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207572#issuecomment-1364799035
X-GitHub-Login: j0lol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has been worked around by adding:
```
  configureFlags = [ "--disable-examples" ]
  ++ lib.optional stdenv.isDarwin "--disable-sdltest";
```

It is possible this could be fixed in the future by bumping SDL2 as well? The issue I linked above suggests this is a problem caused by an outdated package.
