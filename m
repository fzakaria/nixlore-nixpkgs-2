From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: add webroots to ReadWritePaths
Date: Fri, 01 Oct 2021 15:22:19 +0000
Message-ID: <139311.c932324987@nixpkgs.nixlore.dev>
In-Reply-To: <139311@nixpkgs.nixlore.dev>
References: <139311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139311#issuecomment-932324987
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I finally found what I was doing wrong here. I was injecting some `null` values to the ReadWritePaths list by mistake.

Systemd was then unable to parse the whole ReadWritePaths directive. And, as usual, was silently ignoring it instead of throwing an error.

Filtering out the `null` webroots fixes the issue.

@GrahamcOfBorg test acme
