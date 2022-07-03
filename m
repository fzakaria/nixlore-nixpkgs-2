From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: Bracket the nested type descriptions for easier reading
Date: Sun, 03 Jul 2022 19:18:19 +0000
Message-ID: <180007.r1026887688@nixpkgs.nixlore.dev>
In-Reply-To: <180007@nixpkgs.nixlore.dev>
References: <180007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180007#pullrequestreview-1026887688
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding some parentheses is a good idea, but adding them everywhere is not necessary for resolving ambiguities and unnecessary noise won't help with understand and may well be counterproductive.

I think we can make a great improvement by adding one attribute to the types: `descriptionIsAtomic`, which is `true` for types that won't lead to ambiguities when put into a larger context, such as the "or" conjunction of `either`.

I think you'll want to do `enum` and `nullOr` as well.
