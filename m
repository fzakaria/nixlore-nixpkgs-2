From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/sudo: Add support for sudo-rs
Date: Thu, 21 Sep 2023 13:20:09 +0000
Message-ID: <253876.c1729574846@nixpkgs.nixlore.dev>
In-Reply-To: <253876@nixpkgs.nixlore.dev>
References: <253876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253876#issuecomment-1729574846
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I merged it as we can tweak things later, merging this doesn't break anything and it avoids having PRs die, as has happened often enough.

Just to be clear, it *broke* things and things which were predictably mentioned in the review process.

I understand the problem about having PRs to die but using merge privilege to force your way through is a risky strategy because then you have the community who needs to intervene.

> The specific test driver change (2>/dev/null) only changes stderr from being printed out via the console to not being printed out. It can be reverted individually, doesn't change test behavior and should not be used as an argument of "let's revert the whole thing". You can revert that one, I'm fine with it.

Yes, but there's an attitude problem here. We had two lines change in the test driver which caused pains because then someone has to triage what happened, and it does not help that CODEOWNERS are bypassed on those aspects because we lose the information.

> This PR was open for two weeks. We explicitly solicited input on it. We got that. We did stuff, like later the tests got split, as requested. We insist on the module considering it really is a pain in the ass, considering the diff is already just two things and that's it.

This may be a hot take and discouraging, but changes for something like sudo cannot take 2 weeks in my opinion, sudo is at the core of our systems and requires much more scrutiny and should have much more approvals. I know this is not easy, but this is the responsibility of the authors to drive the reviewing process and demand for inputs, there is no way around this otherwise we are just running into everyone does their thing and if they are not happy they just send it and whatever happens.

In 2 weeks, you got reactions, reviews and controversy, that's already a big reason for pausing and taking the time to garner more support for the changes.

Instead, it was sent.

The whole issue here is not really about "what are the issues in that PR?", this PR have been brought to me very early but because I have already too much to deal with, I decided to leave it to their authors and I would have been fine with anything as long as it respects a reasonable review process.

So please ensure that this (:= fast merges while discarding open comments and not taking the time to leave it open) never happens again. PRs dying is a problem, sure, but complicated core changes takes time, and we have to take the time, there is no need to go at speed of light for those changes in Nixpkgs. Remember that folks are *volunteers*.
