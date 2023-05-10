From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: use a unique tmpdir for VDE sockets
Date: Wed, 10 May 2023 08:57:56 +0000
Message-ID: <231032.c1541617089@nixpkgs.nixlore.dev>
In-Reply-To: <231032@nixpkgs.nixlore.dev>
References: <231032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231032#issuecomment-1541617089
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If many people end up needing this, i would suggest to extend the driver script with the functionality of randomizing its TMP dir (even outside the python code. the bash script which calls the python code could do that).

That's not the usual behavior of software that stores state in the tmpdir though. I don't think anybody would expect any program's temporary state to overwrite itself if you run two instances at once. POSIX has mktemp for a reason...

Is there any reason why working around the issue in a wrapper script is better than not having the problem in the first place?
