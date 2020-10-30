From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME module hitting account rate limits due to simultaneous cert creation
Date: Fri, 30 Oct 2020 00:43:13 +0000
Message-ID: <101981.c719103092@nixpkgs.nixlore.dev>
In-Reply-To: <101981@nixpkgs.nixlore.dev>
References: <101981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101981#issuecomment-719103092
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also suspect this could be the real cause of #101445. It could be that if you have multiple certs configured, both write the account data to disk at the same time and thus form a corrupt JSON blob. I will write some tests for this at the weekend and see what is happening. It's likely we will need to implement a lock over "lego run" executions
