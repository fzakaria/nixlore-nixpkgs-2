From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Tue, 13 Jul 2021 08:02:09 +0000
Message-ID: <124055.c878868343@nixpkgs.nixlore.dev>
In-Reply-To: <124055@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#issuecomment-878868343
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "best" way to do this would be to use `LoadCredentials`.
The current problem is that systemd is blocked at version 147 and LoadCredentials doesn't work with that version.
The other problem is to make upstream be able to read a configuration variable from a file. I've worked with upstream for that change, and it should be available in the next release.

So in summary no perfect way to do this. I haven't found a way without LoadCredentials to not have your variable readable.
