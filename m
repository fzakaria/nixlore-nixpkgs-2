From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gfal2: init at 2.22.2; gfal2-python: init at 1.12.2; gfal2-util: init at 1.8.1
Date: Tue, 02 Apr 2024 12:05:58 +0000
Message-ID: <200100.c2031865158@nixpkgs.nixlore.dev>
In-Reply-To: <200100@nixpkgs.nixlore.dev>
References: <200100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200100#issuecomment-2031865158
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the [gfal2 people](https://github.com/cern-fts/gfal2/issues/2#issuecomment-2031239194), the errors encountered by OfBorg, is originated from the GTest library.

Let's add `doCheck = stdenv.hostPlatform.isLinux;` to `gfal2` and see if we could at least get `gfal-ls` and `gfal-copy` work on Darwin.

@ofborg build gfal2.tests.gfal2-minimal
