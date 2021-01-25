From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] mutt: fix for CVE-2021-3181
Date: Mon, 25 Jan 2021 12:17:32 +0000
Message-ID: <110692.c766776695@nixpkgs.nixlore.dev>
In-Reply-To: <110692@nixpkgs.nixlore.dev>
References: <110692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110692#issuecomment-766776695
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The difference was that fetchpatch removes unnecessary lines from the patch while nix-prefetch-url, which I used to get the hash initially, does not. I was able to build mutt successfully on my machine because fetchpatch did not download and alter the patch again because there already was an entry in my nix store with that hash provided by nix-prefetch-url. That obviously did not work for ofborg or you.
