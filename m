From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Only first Python subtest failure is reported by nix-build
Date: Sun, 28 Nov 2021 20:42:10 +0000
Message-ID: <147558.c981148576@nixpkgs.nixlore.dev>
In-Reply-To: <147558@nixpkgs.nixlore.dev>
References: <147558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147558#issuecomment-981148576
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because these tests are very stateful by nature, many test cases rely on state changes from previous subtests.
It also seems that if many tests fail, the extra runtime and deluge of logs would be a net negative in many cases.
The test driver is already quite complicated, so I'm not sure if an optional behavior would be a good addition.
