From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Stdenv overhaul `broken` flag
Date: Thu, 11 Nov 2021 08:29:37 +0000
Message-ID: <140325.c966089477@nixpkgs.nixlore.dev>
In-Reply-To: <140325@nixpkgs.nixlore.dev>
References: <140325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140325#issuecomment-966089477
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is a positive change, but possibly the wrong direction. Specifically, I am a bit sceptical that this will lead to broken being used in the wrong way, for the lack of a more appropriate alternative.

@sternenseemann I agree with your objection. What do you propose as a resolution? I was following this PR primarily due to #48663. I think the idea to overload `broken` came from [here](https://github.com/NixOS/nixpkgs/issues/48663#issuecomment-760233872) and was continued in #109407. Originally we just wanted to override Python packages which were `disabled`. What if we just call it that: `disabled` - where a package on principle *cannot* be built in the given configuration. Setting `broken` can then be reserved for fixable cases, as a stopgap for actually fixing them. @teto What do you think?
