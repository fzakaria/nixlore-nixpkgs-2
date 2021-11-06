From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.ansible-runner: 2.0.2 -> 2.0.3
Date: Sat, 06 Nov 2021 14:37:07 +0000
Message-ID: <144841.c962460850@nixpkgs.nixlore.dev>
In-Reply-To: <144841@nixpkgs.nixlore.dev>
References: <144841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144841#issuecomment-962460850
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Log error of `python3.9-ansible-runner-2.0.3`: http://ix.io/3Ec2

This is quite weird. The tests seem to all pass but there's an internal `pytest` error (in the `pytest-timeout` plugin). This seems like a deeper problem (perhaps not related to `ansible-runner`).

Can you try rerunning? It would be nice if it was reproducible.

Edit: upon deeper inspection: it could be that the `pytest-timeout` sent a `SIGALRM` signal due to an actual timeout. Let me check how `pytest-timeout` is supposed to work.

Edit 2: Indeed, the test timed out. Perhaps we should disable all the tests decorated with `pytest.mark.timeout(xyz)`  :thinking:  Hah, there's just one test like that. I'll disable it.
