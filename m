From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: Without `dontStrip = true;`, PE executables have their timestamps updated during build, breaking reproducibility
Date: Thu, 16 Mar 2023 12:06:33 +0000
Message-ID: <221419.c1471834567@nixpkgs.nixlore.dev>
In-Reply-To: <221419@nixpkgs.nixlore.dev>
References: <221419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221419#issuecomment-1471834567
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah! Go compiles executables with a timestamp that's unconditionally 0 -- see https://github.com/golang/go/blob/5f62ba621e9f1c925912f655901d0550e4a99f39/src/cmd/link/internal/ld/pe.go#L887-L889

So setting it even to a value determined from the source timestamp results in a change we would detect here.
