From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please restore versioned ArangoDB package(s)
Date: Fri, 19 Jan 2024 22:57:53 +0000
Message-ID: <254866.c1901261230@nixpkgs.nixlore.dev>
In-Reply-To: <254866@nixpkgs.nixlore.dev>
References: <254866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254866#issuecomment-1901261230
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, do you think that the following reasoning (copied from the opening message of this thread) doesn't justify adding a versioned attribute?
> 
> > It would be good to have versioned package attributes here, even if it only one version is included. This allows to safeguard against sudden version changes by specifying a versioned package in configuration, so that an administrator would **have** to notice a version change and then possibly take necessary actions (read upgrade instructions, backup/restore, or something).
> > I'm especially concerned about this because previously I encountered breakages in an existing database when performing in-place upgrade of ArangoDB.

My recommendation is for the consumer of arangodb to depend on the specific arangodb_X_Y they wish. The alias is a much simpler mechanism to accomplish this than the proposed patches.  The difference and additional benefit the proposed patch has is that the implementor in nixpkgs will also be reminded if the alias becomes stale.

I'm just not sure it's worth the extra implementation.
