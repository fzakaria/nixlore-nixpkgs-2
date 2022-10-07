From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Fri, 07 Oct 2022 23:57:51 +0000
Message-ID: <194310.c1272167835@nixpkgs.nixlore.dev>
In-Reply-To: <194310@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#issuecomment-1272167835
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really have time to review this right now, but I did a skim over things and it seems like you have a better idea what you're doing in any case. +1 It's nice to have this.

❤️ 

> I'm not sure the alias makes sense given that my expectation for -bin packages in general is that they provide (perhaps patched) upstream binaries?

I did that so people who currently have it in their config wouldn't immediately break, but I'm indifferent and can remove the alias if that's the consensus

> What are the tests actually checking?

This actually runs the upstream tests at https://github.com/lwthiker/curl-impersonate/tree/main/tests! The tests basically run a miniature libcurl binary and selects browser signatures while tcpdump is capturing the packets, and then the test computes the actual signature from the TLS client hello from the packet capture. It compares the actual signature to the known-good signature to ensure that they are accurately impersonating the target browsers
