From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: citrix_workspace issues
Date: Tue, 23 Jun 2020 10:36:52 +0000
Message-ID: <89806.c648059229@nixpkgs.nixlore.dev>
In-Reply-To: <89806@nixpkgs.nixlore.dev>
References: <89806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89806#issuecomment-648059229
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all thanks a lot for your patience and the detailed information you provided!

> The xubuntu installation has citrix 19.10.0.15 (manually installed I think by just downloading official citrix build).

You may want to try out `citrix_workspace_19_10_0` out then.

> However it's 1) working fine 2) not logging the GLib error in question.

So unless this is a 20.04 regression (which would be the case if `citrix_workspace_19_10_0` from Nix works fine), we can be fairly sure that the GLib error is the culprit. I'll try to investigate during the next days after I got an answer from you :) 

> ldd selfservice on the xubuntu version yields a much shorter list of libraries (29) than ldd .selfservice-wrapped in this build (118). Notably, libwebkit2gtk is absent in xubuntu version.

This is probably due to the `runtimeDependencies`-hack. This was needed because some executables needed libraries that aren't loaded in the ELF (IIRC). I'll see if the error may be related to one of those.

> I'll see if I can install the latest citrix on xubuntu and test with that, since it might not be related to this build at all (e.g. might be something I can reproduce in stock citrix 20.04).

While you're at it, can you please check which version of OpenSSL is used (i.e. 1.0.2 or 1.1) for Citrix on XUbuntu?
