From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing: remove unused function runInMachine
Date: Wed, 08 Sep 2021 09:01:03 +0000
Message-ID: <137013.c915051932@nixpkgs.nixlore.dev>
In-Reply-To: <137013@nixpkgs.nixlore.dev>
References: <137013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137013#issuecomment-915051932
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has a test, but no documentation and no designated maintainer. It seems a bit out of place for this to be in the test infrastructure.

For all I know this could be dead code that was held on to because it was exposed through the use of `rec`. A good reason to prefer `let` over `rec`!

Perhaps you could replace the two functions by something like the following, to give it a last chance.

```nix
runInMachine = abort ''The runInMachine function was removed because it is
  not an essential part of the NixOS testing infrastructure. It had no usage in
  NixOS or Nixpkgs and it had no designated maintainer. You are free to reintroduce
  it by documenting it in the manual and adding yourself as maintainer. It was
  removed in https://github.com/NixOS/nixpkgs/pull/137013
'';
```
