From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grafana: provision data in YAML
Date: Sat, 17 Sep 2022 16:02:55 +0000
Message-ID: <191464.c1250096234@nixpkgs.nixlore.dev>
In-Reply-To: <191464@nixpkgs.nixlore.dev>
References: <191464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191464#issuecomment-1250096234
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this makes a lot of sense, thank you for your input!
> However I think we should keep the existing options since we already have docs adn proper type checking for that (and it would be a waste to throw that away)

I think this is a two-fold problem. I currently haven't yet looked at Grafana settings, only on provisioning settings. In case of provisioning settings, we don't need to specify any options explicitly, because the names map 1:1 to the Grafana settings names. I don't know if that's the case for the Grafana settings.
Anyway, I had a discussion about that in NixOS Matrix server, and I was suggested to only keep the most used options around, and everything else should be a part of a `freeformType`. I think that makes sense: from what I understand, RFC42 suggests to remove the options that aren't often used. I am planning on only leaving the most used options, given that doesn't break backwards compatibility.
> I guess we could even allow both `path` and `settings`

I am not sure about that. I think the `services.grafana.provisioning.path` and `services.grafana.provisioning.settings` API makes sense. I think it will make for a much harder transition, though: if we can afford to switch to a `services.grafana.provisioning` that would take in both `path` and `settings` without breaking the API and them emitting a warning to encourage switching to `services.grafana.provisioning.settings` would be best.


As for other things, yes I agree. I will do my best to preserve backwards compatibility. It would also be very nice to have you look at the PR I'll come up with once it's up.

I'll leave the issue hanging for future discussion regarding Grafana specifically.
