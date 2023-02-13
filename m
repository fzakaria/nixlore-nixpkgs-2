From: "gkleen" <gkleen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Mon, 13 Feb 2023 08:42:01 +0000
Message-ID: <169116.c1427549177@nixpkgs.nixlore.dev>
In-Reply-To: <169116@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#issuecomment-1427549177
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> […] Can I just throw in a warning or something about this and call it a day? Or do we want an actual solution for this option, especially considering the present version of this branch is in conflict with the default of the nixos option?

Fwiw I manage a system where there is a separate interface for "management traffic" (LUKS pw) during stage 1 that's brought down before switching to stage 2.  
I would certainly like not having to plug in a bespoke systemd service in stage 1.

Then again I don't really see a way to implement an "actual solution" – networkd seems to just have no provisions to *ever* bring an interface down.  
Maybe throw that warning but also provide an option for a less-bespoke systemd service in stage 1 to bring a given list of interfaces down?
