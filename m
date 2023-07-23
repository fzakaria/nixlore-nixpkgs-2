From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gitea: reconcile module requirements for forgejo
Date: Sun, 23 Jul 2023 08:58:14 +0000
Message-ID: <244866.c1646785847@nixpkgs.nixlore.dev>
In-Reply-To: <244866@nixpkgs.nixlore.dev>
References: <244866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244866#issuecomment-1646785847
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a :+1: and a :heart: because I'd be fine with both solutions (though I'd prefer a full split).

> This is just decreasing the "shared workforce" due to it not working very well in the past, see https://github.com/NixOS/nixpkgs/pull/242863 for a recent example @emilylange had to work on.

Since this was brought up a few times now, I'd like to respond to this as well: I fully agree that the RuntimeDirectory permission thing was unfortunate at best and I also actively reconsidered my stance on the nginx configuration topic (from neutral to - at least - skeptical), so I fully understand @emilylange's frustration here and personally, I'd like to use this to say sorry to you @emilylange, it was never my intention to make your work harder!

While I agree with a split (more on that below), it's important for me to not have bad blood because of it (and we do it purely based on technical reasons) :) 

That being said I think I'd like to mention that both of these issues (assuming I haven't forgotten something else!) were problems for both gitea and forgejo, so they're not strictly related to the issue. However, the `Type = "notify"`-revert was a clear warning sign: we already have a noticeable difference between both codebases (because of the deviating release candence) and if I understand @techknowlogick's comments correctly, further differences are to be expected which also means that we'll probably have even more issues to deal with in the future, so we should learn from this incident now and do a split.

If both the `gitea` and `forgejo` maintainers come to the conclusion in the future that we should go back to the current model, we can still reconsider it.
