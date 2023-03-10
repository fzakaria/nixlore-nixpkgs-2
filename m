From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bc-decaf: linphone-4.4.1-> unstable-2022-07-20
Date: Fri, 10 Mar 2023 09:29:03 +0000
Message-ID: <220420.r1334451748@nixpkgs.nixlore.dev>
In-Reply-To: <220420@nixpkgs.nixlore.dev>
References: <220420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220420#pullrequestreview-1334451748
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This version (876ddb4d465c94f97beba1be450e8538d866cc5d) is in line with the version of Linphone Desktop currently hosted by nixpkgs (5.0.8), you're good to go :+1: 

On version naming: The previous name ("linphone-4.4.1") was an attempt on my part to make it explicit that bc-decaf should closely follow the versions of Linphone Desktop. (Which apparently failed.)

[As noted in the Linphone Desktop derivation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/instant-messengers/linphone/default.nix#L18), BC (Belledonne Communications, the company making Linphone) only officially supports fixed sets of versions for Linphone (the app) and its vendored dependencies. Nixpkgs splits these in-house maintained dependencies into multiple derivations, but that opens the door to version misalignement. (Which could cause crashes among other things)

Here is how I checked that this version was accurate:
1. Open [the official Linphone Desktop app repo on the current 5.0.8 tag](https://gitlab.linphone.org/BC/public/linphone-desktop/-/tree/5.0.8)
2. Follow through the `linphone-sdk` git submodule revision and open [the `external` subdirectory](https://gitlab.linphone.org/BC/public/linphone-sdk/-/tree/d6c7561ffaecb43bce24e5f34c1a8e023fde6503/external)
3. Check that the `decaf` submodule version is the same: [876ddb4d](https://gitlab.linphone.org/BC/public/external/decaf/-/tree/876ddb4d465c94f97beba1be450e8538d866cc5d)

Reviewed-by: ThibaultLemaire <ThibaultLemaire@users.noreply.github.com>
