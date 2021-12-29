From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 3.4.10 -> 3.6.1
Date: Wed, 29 Dec 2021 13:26:28 +0000
Message-ID: <152520.r841404323@nixpkgs.nixlore.dev>
In-Reply-To: <152520@nixpkgs.nixlore.dev>
References: <152520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152520#pullrequestreview-841404323
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error you get when building comes from this line
`cp ../epan/wmem/*.h $dev/include/epan/wmem/`

I think the `*.h` matches a directory and therefore does not proceed copying. You can fix it with:
`cp -r ../epan/wmem/*.h $dev/include/epan/wmem/`

Edit: At a closer look there is no ``epan/wmem/`` in the source for version `3.6.0` so every reference to the `wmem` folder must be removed
