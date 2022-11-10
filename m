From: "DavSanchez" <DavSanchez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcctl: init at 1.0.0.alpha5
Date: Thu, 10 Nov 2022 20:21:17 +0000
Message-ID: <199609.c1310849043@nixpkgs.nixlore.dev>
In-Reply-To: <199609@nixpkgs.nixlore.dev>
References: <199609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199609#issuecomment-1310849043
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have reverted to pulling the available binaries directly, as the maven wrapper used by this application was attempting to get info from the network every time and the double-invocation from a fixed-output derivation changes hashes frequently, making it impractical.

Trying to bypass the wrapper script and using `buildMaven` has issues when checking the dependencies (not all are available in the resulting set's `repo` attribute for some reason).
