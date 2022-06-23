From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unityhub projects do not start properly, reoccuring bug
Date: Thu, 23 Jun 2022 05:15:13 +0000
Message-ID: <177641.c1163940236@nixpkgs.nixlore.dev>
In-Reply-To: <177641@nixpkgs.nixlore.dev>
References: <177641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177641#issuecomment-1163940236
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the same problem and I suspect the problem doesn't lie in the unityhub package itself. Here's what I tried (with the system on 22.05):

```
git checkout origin/nixos-22.05
git checkout origin/nixos-21.11 pkgs/development/tools/unityhub/default.nix
nix-build . --no-out-link --attr unityhub
```

This builds the package the same way as 21.11, except with everything else in 22.05. It fails the same way.
I'm guessing something else that 22.05 brings is not compatible. Note that you can't run the 21.11 unityhub on 22.05 and vice versa, due to an error about mismatching glibc.

Also FWIW I had a weird observation: the problem didn't appear immediately after I switched to 22.05. My system was on 21.11. I upgraded but did not reboot, and unityhub continued to work fine. I remember because the name of the executable changed from just `unityhub` to `unityhub-2.3.2`. Then... I don't know what happened. I still did not reboot, but a few days later it just stopped working.
