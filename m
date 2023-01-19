From: "syberant" <syberant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitoxide: 0.19.0 -> 0.20.0
Date: Thu, 19 Jan 2023 10:59:31 +0000
Message-ID: <210498.c1396788752@nixpkgs.nixlore.dev>
In-Reply-To: <210498@nixpkgs.nixlore.dev>
References: <210498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210498#issuecomment-1396788752
X-GitHub-Login: syberant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, thank you for pointing out the missing curl dependency. I suppose it is propagated from somewhere (though I haven't been able to pin down from where exactly) and it used to work on darwin too as 0.19.0 still passed on darwin while also needing curl. With this in mind it might make more sense to have it as an explicit dependency for both Linux and MacOS.

As an aside I'm curious why you deleted the `libiconv Security SystemConfiguration` dependencies, I believe `Security` in particular used to be needed to satisfy the openssl requirement.
As the openssl package is only added as a dependency for non-darwin systems I'm not sure why it works for you.
