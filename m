From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grafana: drop insecure default secrets
Date: Mon, 14 Nov 2022 10:20:43 +0000
Message-ID: <198113.c1313434440@nixpkgs.nixlore.dev>
In-Reply-To: <198113@nixpkgs.nixlore.dev>
References: <198113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198113#issuecomment-1313434440
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so as promised, I read your comment (having a bit time atm) and in this case I agree with you (note: I still disagree with the opinions about secret handling in general we discussed earlier, but that's out of scope here, though an interesting topic. Perhaps we can discuss about that at the next NixCon ;-) )

To summarize:

* the fact that Grafana forces you to change the default password on the first install makes the issue pretty harmless.
* considering that we already had the behavior of the secret_key before (I'm pretty sure at least) and changing that seems to be quite a pain, let's keep it that way. I mean, we have the JSON stuff placed into a state-directory (a mechanism where dozens of other applications persist their secret stuff), so it's relatively safe (in contrast to storing e.g. db passwords in the store). I don't really understand, why Grafana did this in the first place, if there's a default key, but let's keep it that way then :shrug:
