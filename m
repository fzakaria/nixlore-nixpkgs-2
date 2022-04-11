From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [RFC] types.listOf: actually validate the contents
Date: Mon, 11 Apr 2022 21:44:39 +0000
Message-ID: <168295.c1095597566@nixpkgs.nixlore.dev>
In-Reply-To: <168295@nixpkgs.nixlore.dev>
References: <168295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168295#issuecomment-1095597566
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`toPretty` probably fails miserably on data structures that involve repetition and recursive references. Maybe that's what happened?

In error messages, we shouldn't enter more than two layers of attrsets and/or lists, to avoid infinite recursions and to avoid some unnecessarily large messages.
