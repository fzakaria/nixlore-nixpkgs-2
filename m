From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 93: limesurvey-3.23.0+200813: 2 advisories [6.1]
Date: Mon, 12 Oct 2020 18:29:46 +0000
Message-ID: <99807.c707279529@nixpkgs.nixlore.dev>
In-Reply-To: <99807@nixpkgs.nixlore.dev>
References: <99807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99807#issuecomment-707279529
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, i tried to figure out what the situation is.

https://nvd.nist.gov/vuln/detail/CVE-2020-11456

>LimeSurvey before 4.1.12+200324 has stored XSS

So our 3.23.0+200813 is affected (?)

The issue is fixed in https://github.com/LimeSurvey/LimeSurvey/commit/04b118acce2a74306f365ef329cbe00efc399b26 and was released in any following 4.x release, **but not in their 3.x branch**

the linked issue is not visible https://bugs.limesurvey.org/view.php?id=16019 and not mentioned in the 3.x release notes https://github.com/LimeSurvey/LimeSurvey/blob/939465405466ed8d7be30ff0494ed7f27b03a148/docs/release_notes.txt#L305

it **is** in the 4.x release notes https://github.com/LimeSurvey/LimeSurvey/blob/ee7a208703983cdba73d06043693a71dd37d361d/docs/release_notes.txt#L495

SO i guess when the issue would affect 3.x it would also be fixed in following releases (?) and i can just update to the latest 3.x release? (the branch is still maintained)

and that case the NIST information is wrong

this analysis already took me 36 minutes :(
