From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert the sudo-rs change: #256294, #253876
Date: Thu, 21 Sep 2023 16:42:47 +0000
Message-ID: <256472.c1729937161@nixpkgs.nixlore.dev>
In-Reply-To: <256472@nixpkgs.nixlore.dev>
References: <256472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256472#issuecomment-1729937161
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First a note about something that seems to be quickly becoming a worrying pattern, of which those comments are only the latest incarnation:

> the original maintainer asked for a full separation of the sudo module and sudo-rs module, to which, the original PR author refused to comply with.

I obviously do not know whether that what delroth's objection there, but at least what I understood was that asked for the *tests* to be separate; when I asked for confirmation on doing so, I was called dismissive and told they were disengaging, but I still separated the testsuites.


> caused cross compilation regressions because of ignored comments on `buildPackages` handling

It wasn't ignored, I couldn't understand the comment (“where did `buildPackages` go,” nothing else), and delroth chose never to clarify.

Overall, if you are arguing that there were significant communication issues, I agree... and even reached out to the moderation team asking whether it would be possible for someone to help mediate, before the PR was merged or anything.

However, it takes two to communicate, and I do not think one-sided framing will help resolve the issue.  Same goes to @bendlas :

> @nbraud, if you intend to pursue this further, I'd ask two things of you:
>
> - please try to be more receptive towards feedback and more accommodating in your responses. laying off a PR for a few days when things get too heated, is always an option. 

Not sure what you mean here?
- I requested delroth's opinion, and got it within 10' 
- it was very incongruent with my own understanding of the situation, so I explained what mismatches I saw and asked for clarification
- after a 3 days silence I tagged delroth again, which prompted them to retract their review and say they were not going to engage further.

Until that point, there was no issue with things being “too heated,” and I indeed let things sit for several days.

Some people apparently read that as “being dismissive,” but that was absolutely not the intent.  I am neither a native English speaker, nor neurotypical enough to express dismissal this way; if I'm asking someone to clarify, or if I tell them something is a workaround for a bug in NixOS' test driver, I literally only mean that.


> finding new maintainers after we burned out existing ones, is not.

Agreed.  The interaction in that PR has been a significant burden on me as well (in terms of time and spoons), had a very negative impact on my health both mental and physical, and made me reconsider contributing to nixpkgs at all.

I realise you are framing this as concern for delroth, and I am sure it would be easier to find someone to replace me (in terms of what I currently maintain in nixpkgs) but you only seem to see a small part of what's going on here.


> - separate new functionality from improving existing code's "poor condition".

I kept the PR's history such that they could be easily separated, and even offered to have it split into 2 PRs.  Nobody replied to that at all.

> However, many people's systems depend on sudo and so improving that carries vastly greater risks

I am aware, and that is why I took so many precautions, documented every possible divergence in behaviour I could find even if it's unlikely to be observable in practice, and actively sought out more reviewers beyond @mkg20001.

> it's not fair to expect somebody interested in maintaining usability of the absolute foundation of NixOS to care about the latest rust thing du jour.

Again, I never expected delroth to put in work for sudo-rs support.  I would have been entirely find being told “I don't care, just keep our testsuites separate” or such.

I do not know why I am being told I think that, but please just stop telling people what their own thoughts are.  If there is something that would cause sudo's maintainership more work, just say what the issue is.

Lastly, delroth offered to have me take over maintainership of the sudo drv, as a resolution whatever the problem is, and I did reply I would accept that solution if it was the most sensible way forward.

Obviously I'd *prefer* not to pick up sudo's maintainership if I am going to use a different implementation, simply because it would then be more likely issues could creep in that I do not notice (than if I was a developer who uses o.g. sudo) but that is an acceptable solution as far as I'm concerned, especially so if the issue cannot be conveyed across.
