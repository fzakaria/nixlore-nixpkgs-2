From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/github-runner: Improve description of `url`
Date: Thu, 10 Mar 2022 10:23:36 +0000
Message-ID: <163547.r905619553@nixpkgs.nixlore.dev>
In-Reply-To: <163547@nixpkgs.nixlore.dev>
References: <163547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163547#pullrequestreview-905619553
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Fine with me. Best advice is IMHO to use the URL GitHub displays on the page to add a new runner in the "Configure" section (see the `--url` parameter):

https://user-images.githubusercontent.com/15069839/157641511-49b5a7f0-2540-4529-a369-171331fbb8fe.png

> Btw, I think the implementation of our module is pretty brittle,
especially the part about diffing tokens to check whether they
changed. We should rather just request a new builder registration
every time, it’s not that much overhead, and always set replace so
it is idempotent.

I agree that the module is too complex and, hence, hard to follow. You cannot, however, do a registration on each start as the `token` is rather short-lived (~ 1 hour). To use this approach, we'd need support for PATs. It still wouldn't work for the registration tokens though.

Reviewed-by: veehaitch <veehaitch@users.noreply.github.com>
