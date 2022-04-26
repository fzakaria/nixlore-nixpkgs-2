From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: always call sudo when not root
Date: Tue, 26 Apr 2022 22:46:36 +0000
Message-ID: <170501.c1110321166@nixpkgs.nixlore.dev>
In-Reply-To: <170501@nixpkgs.nixlore.dev>
References: <170501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170501#issuecomment-1110321166
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When `ssh`ing as root, sudo should not be necessary.

While this is true, I'm not sure there is an airtight way to achieve that. I could try to parse the `buildHost` environmental variable, but what if the user is set in the ssh config? I don't want to make the shell code too complicated for what it is. Maybe we inverse the original logic and set a flag to disable the call to sudo unconditionally.
