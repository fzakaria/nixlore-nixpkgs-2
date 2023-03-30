From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pleroma 2.5.1 crashes at startup
Date: Thu, 30 Mar 2023 07:01:07 +0000
Message-ID: <223518.c1489795715@nixpkgs.nixlore.dev>
In-Reply-To: <223518@nixpkgs.nixlore.dev>
References: <223518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223518#issuecomment-1489795715
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that's concerning. I'm running my personal instance on unstable without any issues and can't reproduce that in the unstable VM test :thinking:.

------------------------------------------------------

Upstream recently removed the crypt dependency altogether https://git.pleroma.social/pleroma/pleroma/-/commit/5716654d127921d86b3aa8c9307ab9ac2ca6ab1b, so this issue will likely disappear for the next release.

Looking at the upstream bug tracker, it seems like we're hitting https://git.pleroma.social/pleroma/pleroma/-/issues/3030. 

I poked upstream there: https://git.pleroma.social/pleroma/pleroma/-/issues/3030#note_99394. Depending on their feedback, we'll either temporarily patch pleroma or use the next minor release.


--------------------------------------------------------------

Edit: AH! I actually can reproduce on nixos-unstable, the pleroma test is failing. It runs successfully on 5f9d1bb572e08ec432ae46c78581919d837a90f6. I'm going to git bisect from there, I'll post an update when I'll be done with the bisect.
