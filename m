From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add firstboot and sysusers
Date: Mon, 28 Aug 2023 16:38:20 +0000
Message-ID: <251981.c1696005343@nixpkgs.nixlore.dev>
In-Reply-To: <251981@nixpkgs.nixlore.dev>
References: <251981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251981#issuecomment-1696005343
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are disabled on purpose as neither work with NixOS at the moment.

Sysusers conflicts with our user management.
And firstboot conflicts with our etc management.

I'd personally like to keep it that way unless we have better Integration done. So we should default these flags to false .

Then people like you can override them to true to fix them and make them work without breaking stuff for existing users.


All the things firstboot sets up nixos' activation already takes care of so I dont see a lot of value.

Sysusers might be interesting as it might make it easier to use sysusers files from existing packages. But sysusers is way less featureful than our own declarative user management. E.g. it doesn't clean up users
