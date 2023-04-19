From: "olafklingt" <olafklingt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust: make faust2sc script available
Date: Wed, 19 Apr 2023 17:41:39 +0000
Message-ID: <224395.c1515125244@nixpkgs.nixlore.dev>
In-Reply-To: <224395@nixpkgs.nixlore.dev>
References: <224395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224395#issuecomment-1515125244
X-GitHub-Login: olafklingt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnetophon i had to add some path arguments to the faust2supercollider that I would expect to be already setup by faust itself.
The problem doesn't appear if i Faust within my setup, but when i use faust2supercollider within a flake i had to use those two path arguments:
```
faust -I ${pkgs.faust}/share/faust -A ${pkgs.faust}/include
```
(`-pathlist` shows the paths visible to Faust)
I made faust2supercollider work. But I would suggest to wrap Faust itself having these two arguments.
