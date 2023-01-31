From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustls-ffi: init at 0.9.2 and make possible to build Apache mod_tls with it
Date: Tue, 31 Jan 2023 22:57:51 +0000
Message-ID: <213168.c1411184065@nixpkgs.nixlore.dev>
In-Reply-To: <213168@nixpkgs.nixlore.dev>
References: <213168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213168#issuecomment-1411184065
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have moved the `Security` framework dependency to the `propagatedBuildInputs` dependency when building for Darwin `rustls-ffi`. From what I understand from the darwin world it seems to be correct, anything linking against `rustls-ffi` will need it.

The build of `mod_tls` has also been fixed for darwin, it required access to `Foundation`.
