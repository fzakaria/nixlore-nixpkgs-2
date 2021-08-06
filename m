From: "zeripath" <zeripath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.14.5 -> 1.14.6
Date: Fri, 06 Aug 2021 09:52:14 +0000
Message-ID: <132878.c894145527@nixpkgs.nixlore.dev>
In-Reply-To: <132878@nixpkgs.nixlore.dev>
References: <132878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132878#issuecomment-894145527
X-GitHub-Login: zeripath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not quite sure about the error from the failing test. `Error 1146: Table 'gitea.repository' doesn't exist` looks more like the db wasn't properly set up, not sure if that's an issue in Gitea itself or with the test. It looks a bit like the test is trying to sync the hooks before the db was seeded?

Exactly - the only way that this can happen is that there is no `repository` table in the db. Either the configuration that the command is trying to use is the wrong one or it's being run before the db is set up.
