From: "unhammer" <unhammer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cg3: init at version 1.3.7
Date: Wed, 24 Aug 2022 07:55:38 +0000
Message-ID: <188011.c1225335429@nixpkgs.nixlore.dev>
In-Reply-To: <188011@nixpkgs.nixlore.dev>
References: <188011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188011#issuecomment-1225335429
X-GitHub-Login: unhammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is there a standard way to deal with checkPhase tests that write to files in the test directory?
> 
> Try to make them write to a temp directory if possible. If not shrug we'll have to skip it.

Doesn't seem possible without patching the test runners – they also exit 0 no matter how many failures. I'll see if we can do something upstream. But now there's a minimal passthru sanity check at least (and it runs `make check` which also seems to test something).
