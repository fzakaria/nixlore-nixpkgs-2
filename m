From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-workspace: add systementry sessionmanagement patch
Date: Mon, 05 Oct 2020 10:52:24 +0000
Message-ID: <99582.c703555446@nixpkgs.nixlore.dev>
In-Reply-To: <99582@nixpkgs.nixlore.dev>
References: <99582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99582#issuecomment-703555446
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, I can also reproduce the problem on the lockscreen. I don't see any fix upstream be it in code or as a related bugtracker ticket.

I need help here, there's a hole in my understanding of kde-workspace.

As far I understand, the item visibility is defined at https://invent.kde.org/plasma/plasma-workspace/-/blob/master/lookandfeel/contents/lockscreen/LockScreenUi.qml#L277

The `sessionsModel.canSwitchUser` is the right way to get the capability, I don't see anything wrong :/ 

However, this action item is clearly not visible. Meaning either `sessionsModel.canStartNewSession` or `sessionsModel.canSwitchUser` is not verified in our context.

Any idea what could happen here @ttuegel? Are you in contact with some upstream dev. They might be able to help here.

I'd be interested to see if your systemd patch fixes this issue. If it is, I guess we should investigate the `sessionsModel.canSwitchUser` implementation.
