From: "MetalArend" <MetalArend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SmartGit is not starting, crashes with error "Could not create transient scope for PID"
Date: Wed, 17 Aug 2022 19:32:46 +0000
Message-ID: <185830.c1218411199@nixpkgs.nixlore.dev>
In-Reply-To: <185830@nixpkgs.nixlore.dev>
References: <185830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185830#issuecomment-1218411199
X-GitHub-Login: MetalArend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, after a bit more investigating, it seems that smartgit does not install a jre package if it is missing. After looking into the bin directory, it seems there is a .smartgit-wrapped script, that failed with the error that jre 11 is missing. After installing that through home-manager, at least the .smartgit-wrapped script is able to start through the commandline. However, the link available in the Applications overview is not opening anything. Could it have something to do with a nixos upgrade from 21.05 to 22.05?
