From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: migrate buildDotnetModule update scripts to use fetch-deps
Date: Fri, 09 Sep 2022 13:21:50 +0000
Message-ID: <187359.c1241970048@nixpkgs.nixlore.dev>
In-Reply-To: <187359@nixpkgs.nixlore.dev>
References: <187359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187359#issuecomment-1241970048
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied ~~https://github.com/NixOS/nixpkgs/pull/190403#discussion_r966861324~~ and https://github.com/NixOS/nixpkgs/pull/190403#discussion_r966863859.

Edit: I messed something up, I thought I applied the first comment too but it turns out I didn't. I'm getting the following error with the suggestion from https://github.com/NixOS/nixpkgs/pull/190403#discussion_r966861324 @SuperSandro2000:

```
error: attempt to call something which is not a function but a string

       at /home/ivv/nix/nixpkgs/pkgs/development/compilers/dotnet/build-dotnet.nix:119:33:

          118|     # Convert a "stdenv.hostPlatform.system" to a dotnet RID
          119|     systemToDotnetRid = system: runtimeIdentifierMap.${system} or throw "systemToDotnetRid: unsupported platform ${system}";
             |                                 ^
          120|   };
```
While the `if` statement we have now works fine.
