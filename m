From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ephemeral: Patch to disable paid and native infobars
Date: Thu, 20 Aug 2020 20:20:09 +0000
Message-ID: <94626.c677882937@nixpkgs.nixlore.dev>
In-Reply-To: <94626@nixpkgs.nixlore.dev>
References: <94626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94626#issuecomment-677882937
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems to me that it should be OK to merge this. Since the patch is disabled by default I think that the intent of the Ephemeral developers is honored. The patch would only be enabled by conscious decision corresponding to the user consciously closing the bars within the application. So, unless any objection arises I will merge this in a few days (Aug 22 or 23).

My main objections are that I'd have to maintain the patch (likely indefinitely) and there's actually better ways that we could handle this that upstream could accept. 

Is the issue here that the infobars appear after sometime instead of staying "dismissed"?

TBH, the more expected behavior is that there is a key that would have the same of the infobars in it, and once that key gets added those values (by virtue of you dismissing it) it's stored that those infobars are viewed and they aren't shown again. But I can see for the developers that's not a good way to get payed for your work :grin:

In the source code they should be shown once a month https://github.com/cassidyjames/ephemeral/blob/main/src/Application.vala#L33, I think that's incredibly reasonable. So I don't think I'd propose to the devs to "just please only show this once", but instead how about `warn_native_for_session` and `warn_paid_for_session` can become gsettings (maybe not configurable in the ui either). The distributor could then ship a dconf override with the application to then disable these.

Let me know what you think so we could perhaps open an issue. My current disposition on this patch is to not accept it.
Considering I'm it's maintainer I will close the PR for now.
