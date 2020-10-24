From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cctools-port 949.0.1 broke various builds on macOS
Date: Sat, 24 Oct 2020 19:35:37 +0000
Message-ID: <101330.c716044426@nixpkgs.nixlore.dev>
In-Reply-To: <101330@nixpkgs.nixlore.dev>
References: <101330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101330#issuecomment-716044426
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I think this is also causing haskellPackages.trifecta to fail which is blocking the unstable channel 👀 https://hydra.nixos.org/build/129070963/nixlog/1

It seems to me that there is a deeper issue here involving the new cctools and how they are being invoked:
- Why are two min versions being passed? Can we avoid that?
- If not, is it feasible going forward to keep patching this warning out of cctools?
