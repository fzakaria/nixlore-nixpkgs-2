From: "LennartSpitzner" <LennartSpitzner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: populated, chowned directories with `nixpkgs.dockerTools.streamLayeredImage`
Date: Wed, 21 Sep 2022 12:50:27 +0000
Message-ID: <192240.c1253665226@nixpkgs.nixlore.dev>
In-Reply-To: <192240@nixpkgs.nixlore.dev>
References: <192240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192240#issuecomment-1253665226
X-GitHub-Login: LennartSpitzner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also managed to cause this problem while testing:

> warning: skipping suspicious writable file '/nix/store/iqmbzkvrk40gx100biizbnn3vnbr3k7s-blah/some/file.txt'

by some overzealous `chmod` in one of these scripts. I don't know if this was caused by `runAsRoot` or `fakeRootCommands`. Ideally this could not happen, otherwise there should be a warning to not call the `chmod` the wrong way (and that you should check against this).
