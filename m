From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix expose forAllSystems
Date: Thu, 29 Dec 2022 11:28:40 +0000
Message-ID: <208020.c1367254736@nixpkgs.nixlore.dev>
In-Reply-To: <208020@nixpkgs.nixlore.dev>
References: <208020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208020#issuecomment-1367254736
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whole nixpkgs works on the principle of having attributes for all platforms and builds failing if it a derivation doesn't build.

So the whole idea that lack of an attribute means platform isn't support won't work since the user will learn quickly it's a broken promise.

But flakes makes `system` in the outputs turns a build error that contains relevant information what went wrong into

```
error: attribute 'armv6l-linux' missing
```

Creating a door for the user to be confused about: Did I forget something? Did I mistype something?

Now they need to ask all flakes they depend on to specify that platforms so that you can even try to see if it builds.

All this complexity costs for what exactly?
