From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vvvvvv: init at 2.3.6
Date: Sun, 03 Jul 2022 04:17:54 +0000
Message-ID: <176140.c1173008558@nixpkgs.nixlore.dev>
In-Reply-To: <176140@nixpkgs.nixlore.dev>
References: <176140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176140#issuecomment-1173008558
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Personally I'm ~fine with this, I think I preferred the requireFile solution from the earlier solution though. It's a little difficult since I believe since hydra is going to cache the data.zip it will "redistribute" it even when building the unfree version. Its just being distributed _without_ any of the other binaries at all. Even though I think the allowed distribution is only when distributing it with make and play.
> 
> If both are marked as not being redistributable I think the problem goes away
> 
> but lets give the people involved in the last PR a chance to have some input
> 
> @anna328p @leo60228

I think a good way to do this is to make data.zip a derivation with two versions, one unfree-redistributable and one unfree (with requireFile maybe?). pass the unfree derivation to the full version of the game, and the unfree-redistributable version to the make and play edition. this means they would have different hashes? i am not sure
