From: "PuercoPop" <PuercoPop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundlerApp is unable to install/build gem from a git source
Date: Thu, 15 Jun 2023 05:15:54 +0000
Message-ID: <128223.c1592376163@nixpkgs.nixlore.dev>
In-Reply-To: <128223@nixpkgs.nixlore.dev>
References: <128223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128223#issuecomment-1592376163
X-GitHub-Login: PuercoPop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Animeshz I figured out the workaround by reading the error from nix log `path to drv`. Seeing the call to find being the error and looking for the expression responsible for making the call. Found it was the the installManpages option as you linked above.

However I'm not familiar enough with the process to know what is the proper way to fix this. It seems the reason it fails is because in `${basicEnv}/${ruby.gemPath}/gems/` only has the dependencies of the gem we are building, not the gem itself. Should the man page installation happen in a latter phase? Should it look for the gem man pages in a different place? In what phase it is running?
