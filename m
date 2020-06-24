From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.dockerTools.buildLayeredImage issues
Date: Wed, 24 Jun 2020 21:56:49 +0000
Message-ID: <91369.c649094461@nixpkgs.nixlore.dev>
In-Reply-To: <91369@nixpkgs.nixlore.dev>
References: <91369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91369#issuecomment-649094461
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quite likely somewhat of a regression caused by that commit. A commit which is itself a fix for a regression, caused by a fix for another regression (the one where changes elsewhere in `/nix/store` cause `tar` to go paranoid and error out).
The logical step forward is to end this inception-style regression layer cake with either #91084 as mentioned by @purcell (thanks!).

An alternative solution to the original problem is to remove the offending check from `tar` by patching its sources. But that's really only relevant if aforementioned PR has the same problem or doesn't get merged, which I hope is very unlikely.
