From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cargo-generate broken on darwin
Date: Sat, 20 Aug 2022 08:08:11 +0000
Message-ID: <186766.c1221255185@nixpkgs.nixlore.dev>
In-Reply-To: <186766@nixpkgs.nixlore.dev>
References: <186766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186766#issuecomment-1221255185
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for issue. It seems to me that tests are written in a way which is incompatible with nix as they make assumption of from which directory tests will get run. Do I understand this failure correctly? In particular `&PathBuf::from(\"../\")).unwrap().starts_with(\"/Users/\")'` seems to be expected to fail from store. Maybe we can just disable this test on Darwin.
