From: "squell" <squell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sudo-rs tracking issue
Date: Wed, 20 Sep 2023 08:28:56 +0000
Message-ID: <253465.c1727225355@nixpkgs.nixlore.dev>
In-Reply-To: <253465@nixpkgs.nixlore.dev>
References: <253465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253465#issuecomment-1727225355
X-GitHub-Login: squell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another minor difference: It looks like sudo-rs does not support wildcards in arguments, opting to interpret them as literal wildcards instead

@yorickvP is correct, we actually actively removed that functionality here: https://github.com/memorysafety/sudo-rs/pull/334 (in technical terms, changing the matcher for arguments from a `glob::Pattern` into a `Option<Box<[String]>>`).
