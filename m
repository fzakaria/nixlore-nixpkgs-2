From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [DRAFT] Add librewolf
Date: Tue, 31 Aug 2021 22:59:47 +0000
Message-ID: <136343.c909710150@nixpkgs.nixlore.dev>
In-Reply-To: <136343@nixpkgs.nixlore.dev>
References: <136343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136343#issuecomment-909710150
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, annoying, this fails with:

```
/build/firefox-91.0.1/widget/gtk/nsClipboardWayland.cpp:225:24: error: out-of-line definition of 'SetWaylandDragContext' does not match any declaration in 'WaylandDataOffer'
void WaylandDataOffer::SetWaylandDragContext(
                       ^~~~~~~~~~~~~~~~~~~~~
/build/firefox-91.0.1/widget/gtk/nsClipboardWayland.cpp:416:20: error: cannot initialize object parameter of type 'DataOffer' with an expression of type 'WaylandDataOffer'
  GdkAtom* atoms = mDataOffer->GetTargets(&targetNums);
                   ^~~~~~~~~~~~
/build/firefox-91.0.1/widget/gtk/nsClipboardWayland.cpp:430:10: error: cannot initialize object parameter of type 'DataOffer' with an expression of type 'WaylandDataOffer'
  return mDataOffer->GetData(mDisplay, aMimeType, aContentLength);
         ^~~~~~~~~~~~
/build/firefox-91.0.1/widget/gtk/nsClipboardWayland.cpp:446:17: error: incompatible pointer types assigning to 'DataOffer *' from 'WaylandDataOffer *'
    dataOffer = new WaylandDataOffer(aWaylandDataOffer);
                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```

Unsure whether any of the patches introduce this, or if it's an incompatibility with the settings we set in the common Firefox compilation config, but I think the general approach stays the same despite this.
