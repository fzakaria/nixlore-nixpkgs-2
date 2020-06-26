From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: citrix_workspace issues
Date: Fri, 26 Jun 2020 16:32:11 +0000
Message-ID: <89806.c650273680@nixpkgs.nixlore.dev>
In-Reply-To: <89806@nixpkgs.nixlore.dev>
References: <89806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89806#issuecomment-650273680
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, this is the backtrace with debugging symbols from `libwebkitgtk`: https://gist.github.com/Ma27/47dedbad2e3352a35f3dc600ff27a52a

Indeed this is related to `getInjectedBundleInitializationUserData`. However, I'm slightly confused, according to the upstream docs (https://developer-docs.citrix.com/projects/workspace-app-for-linux-oem-guide/en/latest/customize/#ui-dialog-library), the strings between their dialog lib and the application should(tm) be utf8-encoded.

Unfortunately I couldn't retrieve any information about the argument-values from `gdb` due to missing symbols. I guess that this is somehow related to missing debug symbols from all Citrix libraries (I locally declared `dontStrip = true` to make sure that those would've been retained).

I have to mention that I already went down several rabbit-holes in the past weeks because of that and debugging this is beginning to eat too much of my time, so I'll have to step down a bit from investigating this for now, sorry! In case someone else wants to take over, I'm totally fine with this (commiters can also push to my `citrix_workspace`-branch), otherwise I'll restart working on this in a few days or weeks.

@cebaa the question is, how we want to proceed here. A few other features like `configmgr` and `storebrowse` do work now, so if that's sufficient for you, we could merge the PR as-is and open an issue about the `selfservice` issue. Otherwise, the best solution for now would be to use a VM, unfortunately.
