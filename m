From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] USE_SYSTEM_PYBIND11 instead of USE_SYSTEM_BIND11 in torch
Date: Tue, 22 Aug 2023 00:47:12 +0000
Message-ID: <250632.c1687249613@nixpkgs.nixlore.dev>
In-Reply-To: <250632@nixpkgs.nixlore.dev>
References: <250632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250632#issuecomment-1687249613
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's tricky since there's not a single place we can grab all these flags (afaik) from PyTorch itself to check that they're valid.

I guess we could do something where we grep the result of the configure phase to search for unused variables/flags? Though that relies on the python script/CMake recognizing and reporting such flags (which are pass as environment variables 😱).
