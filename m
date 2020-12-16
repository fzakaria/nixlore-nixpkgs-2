From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: createHome: Ensure HOME permissions, fix description
Date: Wed, 16 Dec 2020 17:38:47 +0000
Message-ID: <106995.c746700990@nixpkgs.nixlore.dev>
In-Reply-To: <106995@nixpkgs.nixlore.dev>
References: <106995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106995#issuecomment-746700990
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, sure, `tmpfiles` isn't a great solution... but it is declarative, can be made relatively reproducible (under certain circumstances), and will get the job done in my scenario where I need it to.

As far as racing goes - this is not a race, there is a strict ordering here I believe: user creation, followed by `tmpfiles` creation.
