From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: restartTriggers doesn't work for user services
Date: Tue, 09 Dec 2025 16:02:30 +0000
Message-ID: <246611.c3633034752@nixpkgs.nixlore.dev>
In-Reply-To: <246611@nixpkgs.nixlore.dev>
References: <246611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246611#issuecomment-3633034752
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As one of the earlier comments here states, this is not something that has ever worked, I think probably feature request would describe it better than bug. As for implementation, it should be relatively straightforward. For system units, we go through all nixos managed unit files to determine what needs to change, the same could be done for user units that nixos manages. I imagine it could get hairy when interacting with user units located in the users home directory (e.g. user units written by home-manager), but the same could be said for system units that show up in /run, so maybe not as big as a problem.
