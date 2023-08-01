From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] netbox: 3.5.6 -> 3.5.7 + migration fixes + upgrade NixOS test
Date: Tue, 01 Aug 2023 12:52:45 +0000
Message-ID: <246354.c1660252798@nixpkgs.nixlore.dev>
In-Reply-To: <246354@nixpkgs.nixlore.dev>
References: <246354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246354#issuecomment-1660252798
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that if any command in the `preStart` fail, the `preStart` script doesn't continue, and netbox itself doesn't start. I guess the question is, should we start netbox if `preStart` fails? If the reindex command fails, it's most likely fine, but if the database migration fail, I think it should need human intervention.
