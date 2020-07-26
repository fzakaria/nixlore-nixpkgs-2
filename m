From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oneDNN: compile without -msse4.1
Date: Sun, 26 Jul 2020 07:14:27 +0000
Message-ID: <93747.c663949207@nixpkgs.nixlore.dev>
In-Reply-To: <93747@nixpkgs.nixlore.dev>
References: <93747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93747#issuecomment-663949207
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmpf. We seem to get further, but still no dice:

https://hydra.nixos.org/build/124427154/nixlog/1

Now 9/101 tests fail. It seems that OneDNN is really not tested by upstream on machines without SSE4.1. The problem is that every time this gets built on `ike` (or another older Hydra machine), the build fails along with all dependencies with long build times, such as PyTorch. Maybe we should consider disabling tests @bhipple @alexarice ?
