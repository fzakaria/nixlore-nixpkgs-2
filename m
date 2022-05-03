From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doc: add instructions to rename a package
Date: Tue, 03 May 2022 16:58:45 +0000
Message-ID: <142873.c1116331994@nixpkgs.nixlore.dev>
In-Reply-To: <142873@nixpkgs.nixlore.dev>
References: <142873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142873#issuecomment-1116331994
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak sure, but interpreting comments probably wouldn't be very nice. You could write a little wrapper around `builtins.trace` like this:

```nix
mkRename = old: new: date: builtins.trace "${old.pname} was renamed to ${new.pname} on ${date} and the old name is now deprecated and will be removed in a future release"
```

Some more code missing there that I haven't bothered to write, but I'll probably make a PR for this *eventually*, got a lot of stuff to work on at the moment.
