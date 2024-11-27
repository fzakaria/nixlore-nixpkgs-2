From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: staging-next 2023-06-02/coreutils-9.3 broke all builds on nfs for me
Date: Wed, 27 Nov 2024 13:57:29 +0000
Message-ID: <244331.c2503946982@nixpkgs.nixlore.dev>
In-Reply-To: <244331@nixpkgs.nixlore.dev>
References: <244331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244331#issuecomment-2503946982
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one possible solution is[^1]:

https://github.com/rski/nixpkgs/commit/daabbf44c5ab54371873ca673014c86bf3fb86ca, making defaultUnpack do:

        cp -r --reflink=auto -- "$fn" "$destination"

instead of cp -rp, perhaps even adding

       --preserve=mode,timestamps

I'm not sure what would break if I changed these flags though, and I'd rather not be responsible for melting down the entire nix ecosystem

[^1] I haven't tested it because building on nfs is horribly slow, but I think it should work.
