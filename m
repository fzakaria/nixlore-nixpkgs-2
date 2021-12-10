From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Audacity_3.0.2_:_can=E2=80=99t_close_after_saving_project_o?= =?utf-8?q?n_NixOS_21.05?=
Date: Fri, 10 Dec 2021 16:51:26 +0000
Message-ID: <130347.c991131570@nixpkgs.nixlore.dev>
In-Reply-To: <130347@nixpkgs.nixlore.dev>
References: <130347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130347#issuecomment-991131570
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's a security issue. Based on a cursory reading of [the docs](https://www.sqlite.org/dbpage.html) however, I do think we shouldn't enable it globally. I dug in a bit, and it seems that it's only used for some optional functionality (or at least optional enough that [tenacity checks for it at runtime](https://git.sr.ht/~tenacity/tenacity/tree/master/item/src/ProjectFileIO.cpp#L2392). Which also leads me to the conclusion that this wouldn't happen with tenacity. Would using tenacity instead of audacity be a workable solution for you?
