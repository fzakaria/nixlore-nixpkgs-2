From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fontdir: Consider scalable fonts in index fonts.dir
Date: Tue, 01 Sep 2020 20:10:52 +0000
Message-ID: <96697.c685104795@nixpkgs.nixlore.dev>
In-Reply-To: <96697@nixpkgs.nixlore.dev>
References: <96697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96697#issuecomment-685104795
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's done in a few places but should be done only for good reasons. Technically, it's an impurity because it makes (in this case xwayland) access a path that's outside the system closure. A notable example is `/run/opengl-driver` that is needed to not make every software depend on specific hardware/drivers of the running machine.

I don't have strong opinions; particularly in case I don't think any side effect will be so bad (not as in the opengl case, at least). 

> I can give that approach a try, if it's not convincing enough in tests, we can simply remove the commit.

Of course, feel free to experiment.
