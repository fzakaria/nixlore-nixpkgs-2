From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pleroma: wrap pleroma_ctl with RELEASE_COOKIE
Date: Wed, 16 Mar 2022 14:03:55 +0000
Message-ID: <164398.c1069166096@nixpkgs.nixlore.dev>
In-Reply-To: <164398@nixpkgs.nixlore.dev>
References: <164398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164398#issuecomment-1069166096
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As pointed by @Kloenk , the env variable need to be set to the actual cookie value, not the path to the file containing it.

I just force pushed a small change `cat`-ing the content of the file to a variable. Sadly, `wrapProgram` is escaping the string value, we have to come up with our own wrapper :(
