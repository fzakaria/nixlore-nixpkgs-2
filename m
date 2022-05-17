From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible: add jmespath by default
Date: Tue, 17 May 2022 20:31:31 +0000
Message-ID: <173364.c1129290432@nixpkgs.nixlore.dev>
In-Reply-To: <173364@nixpkgs.nixlore.dev>
References: <173364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173364#issuecomment-1129290432
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, I'm not quite sure what to do about the ansible package. It should probably offer an `extraPackages` option, to which python packages can be passed, because we simply can't track all dependencies here and different users will need different things and just one broken dependency will break things for all users.

In my real world daily usage we just install `ansible-core` and handle the rest via collections in `requirements.yml`, with additional python dependencies being shipped via a `requirements.txt`.
