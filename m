From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion: can't be unpacked/built on macOS because of filenames
Date: Tue, 29 Dec 2020 00:30:17 +0000
Message-ID: <107768.c751905195@nixpkgs.nixlore.dev>
In-Reply-To: <107768@nixpkgs.nixlore.dev>
References: <107768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107768#issuecomment-751905195
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

generally, the "quick and dirty" way to fix this is to just delete all file paths which contain unicode, and then the hash should be able to be shared.

Tests within nixpkgs are usually valuable because they demonstrate that the package can work. But nixpkgs doesn't have to be as thorough as upsteam, so having to reduce some code coverage to support many platforms I think is a decent trade-off.
