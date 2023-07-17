From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl-impersonate-bin: 0.5.3 -> 0.5.4; follow upstream on platforms
Date: Mon, 17 Jul 2023 16:15:54 +0000
Message-ID: <243827.c1638457567@nixpkgs.nixlore.dev>
In-Reply-To: <243827@nixpkgs.nixlore.dev>
References: <243827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243827#issuecomment-1638457567
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fingerprinting in the tests is fully comprehensive for all TLS handshake client hello parameters aside from the client random value and is also somewhat comprehensive for initial HTTP/2 frame settings. You can see some details on what upstream does to test this against actual browser captures at https://github.com/lwthiker/ts1 and in some of the linked blog posts

Since those tests are how the author confirms that their own binary builds have identical fingerprints to the actual browsers it attempts to impersonate, is there any other data you think should be used for that comparison? Perhaps if there is something missing in those tests, we can work with upstream to improve theres

Otherwise the upstream build may itself be distinguishable from the actual browsers and testing against it would not be helpful for determining impersonation properties

Does that make sense?

Unless I'm misunderstanding, I really just feel like if the upstream tests are unable to catch a fingerprint problem, then testing our arbitrary build of curl-impersonate against another arbitrary build of curl-impersonate (instead of testing against the actual browsers it is supposed to be impersonating) does not help here
