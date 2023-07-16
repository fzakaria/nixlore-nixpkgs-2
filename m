From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] musescore: 4.0.2 -> 4.1.0
Date: Sun, 16 Jul 2023 19:36:23 +0000
Message-ID: <243298.c1637172953@nixpkgs.nixlore.dev>
In-Reply-To: <243298@nixpkgs.nixlore.dev>
References: <243298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243298#issuecomment-1637172953
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh and BTW I was wondering what kind of error do you get when `sandboxProfile` is not set to that `qtbase.__propagatedSandboxProfile`...

One of the Qt applications using during the build process will crash during when the sandbox is enabled. See #234122 for details.

In theory, the profile should be propagated to anything using qtbase. It doesn’t seem to work though (see #237458).
