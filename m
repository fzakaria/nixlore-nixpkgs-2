From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Fri, 10 Sep 2021 08:03:29 +0000
Message-ID: <128749.c916713375@nixpkgs.nixlore.dev>
In-Reply-To: <128749@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#issuecomment-916713375
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand correctly, here is where we stand

`fetchNodeModules`:
Pros:
- could potentialy be used right away
- will help separating the dependency that nodePackages have upon each other. (at the moment in order to add or update one of the nodePackages, you need to update all of them).
- separating any package from the nodePackages cluster potentially reduces the amount of generated code today.
- would make contributing new javascript packages much easier.
Cons:
- can only be used with package-lock.json, so there might be a need to commit a lock-file, or to have upstream have their lock-file up to date.
- Uses FOD, so potential breakage of the sha-256 generation upon new versions of npm.
- Uses FOD, so a change in sha-256 might get picked up much later, when someone tries to build on local.
Unresolved
- does the hash change depending on the platform ?

It seems to me that this needs package maintainers to be active in maintaining their package. let's not forget that the current update process is so intense, that people are getting discouraged from contributing altogether (reference in the HN post). Perhaps we could let package maintainers decide what they prefer ?

The discussion has surfaced that this could be a temporary solution waiting for a better one. I still don't see the problem of going forward with this and then changing/pushing for another solution when it's ready.

`npmlock2nix`:
Pros:
- does not use FOD or IFD
Cons:
- only usable with a package-lock.json, so potentially there would be a need to commit lockfiles

I don't see why this npmlock2nix cannot co-exist with fetchNodeModules. There are potentially problems left, but I feel if we mark this as beta in the documentation, we could potentially get more feedback from direct usage today. If somebody has a lock-file for which npmlock2nix is broken, they can try fetchNodeModules.

Regarding potentially different hashes on different platforms. One dirty solution could be to just have an if statement with the different platforms. It might not look pretty, but if with this 'trick' we can reduce the amount of generated code today, IMHO it's still a win.

regarding the potential bug of the current implementation
@zhaofengli I've tested the code you gave. The hash is different from me, this is what builds
```
nodePackages.fetchNodeModules {
  src = fetchFromGitHub {
    owner = "nttgin";
    repo = "BGPalerter";
    rev = "v1.28.1";
    sha256 = "sha256-Y0atkJfZxjUOGPQ3goXS/YD5SsX9ZjpbM0Nc5IuaFP4=";
  };

  makeTarball = false;
  exposeBin = true;
  sha256 = "sha256-UJuev/bqTTWjsrWiFWCSWZBlFxfaZH0X6IiQypbT+04=";
}
```
could you give more detail on the bug you are encountering ?
I've tried building this inside of nixpkgs, and I couldn't see anything out of the ordinary, inside the result I have
```
❯ ls
Permissions Size User Date Modified Name
dr-xr-xr-x     - root  1 Jan  1970  bin
dr-xr-xr-x     - root  1 Jan  1970  lib
```
(which node_modules inside lib)

I have time to test this more, I am happy to help here.

One more thing that has not been addressed is how this would play out with yarn.
Basically at the moment, a lot of people go against the upstream lock and commit a yarn.lock (even if upstream is using package-lock.json for example) just because yarn2nix is more reliable than node2nix. We could potentially get rid of the generated code there.
The problem would be left when upstream packages originally use yarn.lock.

After we have resolved some of the questions left, would it make sense to merge this and keep it in an alpha state ? What I mean by that is that we can test with several packages for a couple of weeks and not add anything in the documentation. It seems to me that the chances for people to find this if it's not documented are very slim. After we have covered enough test cases, we could add the documentation and mark it as beta.

please let me know if I've forgot anything.
