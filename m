From: "JuJulius-Pepperwood" <JuJulius-Pepperwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fortune: Revert add an option to let user use offensive
Date: Wed, 16 Nov 2022 13:01:16 +0000
Message-ID: <201391.c1316986539@nixpkgs.nixlore.dev>
In-Reply-To: <201391@nixpkgs.nixlore.dev>
References: <201391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201391#issuecomment-1316986539
X-GitHub-Login: JuJulius-Pepperwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>As a package maintainer, my concept is that to provide as many as options that upstream has to let user choose what they want. 

yes, and I agree. That is the reason why I like NixOS and nixpkgs so much and run NixOS and home-manager on three different computers.

However in this specific case, the nastiness of what's in there voids the usual maintainer guarantee/responsibility/desire to make things configurable. Overlays still make it possible, in my opinion nixpkgs does not have a responsibility towards its own goals and users to make this possible.

>exploding_headscreamnauseated_face I had no idea. The swastika makes it actually illegal in Germany! You can't really claim that it's there for educational or artistic purposes (the only allowed exceptions)

Thank you, I'm glad you see it this way because this is exactly how I see it too.

>Could we not patch out the offending fortunes?

That's a good question, it's worth asking and answering but ultimately I think it is not a thing I can do. I will also put forth that it is not something anyone can do, not without an amount of effort and time that exceeds moderate. In the offensive dir of fortune:

```
cat * | grep -v '%' | wc -l            
34939
```

That is 35 thousand lines of fortunes, excluding the % which separates fortunes from each other. The A4 notebook in front of me has 30 lines. That would make the fortunes 1000 pages. If I write a fortune out, the line break matches the width of the page too, so 1000 is about right.
So the project becomes reading 1000 pages of this stuff, stopping to note which ones are bad. And, this would not be anywhere near as enjoyable as any book. It's a collection of quotes and symbols, which will make me feel bad. Even assuming that someone does do it, do they get the final say? Does a second person need to do it then to affirm that the really ugly fortunes were removed? Will they agree? If it falls under the moderation scope, what does it mean for the community? Does the moderation team need to be involved? Do we need to take a step back and create guidelines to guide anything under the NixOS org umbrella[^1]? 

It's a long, difficult, tricky process and it sheds light in areas that might still lack precedent in the community. Coming back to `I really enjoy the atheist jokes generally speaking.`, I do too, I found an example of one in the offensive dir that despite all made me chuckle. But the amount of work needed to preserve the ok stuff seems disproportional. Plus, if it were done, I would like to see this filtering done upstream, in the same way  the offensive dir was created in the first place: https://github.com/Distrotech/fortune-mod/blob/master/Offensive

To conclude:
- Nothing of value would be lost if we removed this flag that amongst other  good and bad things enables a plethora of Hitler quotes, overlays still exist
- I personally want to see this removed. To feel comfortable I want a bigger air gap between the nixpkgs packaging of fortune and the fortune hitler extensions
- Trying to shift through all the fortunes to preserve ok ones and remove bad ones is a huge undertaking. It's not for us to do, it is for upstream or a fork.

[^1] I looked for something like this actually before the PR, I did not find it.
