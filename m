From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: 2.1.2 -> 2.2.0
Date: Tue, 29 Nov 2022 07:13:40 +0000
Message-ID: <203547.c1330184081@nixpkgs.nixlore.dev>
In-Reply-To: <203547@nixpkgs.nixlore.dev>
References: <203547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203547#issuecomment-1330184081
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Potentially good news, @jpotier! It looks like the VCV Rack makefiles are just scanning an architecture string for `arm64` and not detecting the right architecture because in your environment that instruction set is instead called `aarch64`. But `arm64` and `aarch64` are effectively the same thing, so I _think_  I just need to pass an extra flag to `make` in the case that one is building on aarch64-linux.

I amended my commit to conditionally add that flag; see if with this latest version you can build VCV Rack on the Pinebook.
