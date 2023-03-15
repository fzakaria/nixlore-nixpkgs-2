From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Wed, 15 Mar 2023 12:20:24 +0000
Message-ID: <221229.c1469906293@nixpkgs.nixlore.dev>
In-Reply-To: <221229@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#issuecomment-1469906293
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out what was wrong with syncing - I forgot to add `buildFeatures = [ "rusttls" ]` to the rust bridge, which is where http requests happen... so it just couldn't do tls and gave a kinda bad error.

Easy enough to fix, and syncing seems happy now :grinning:
