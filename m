From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vector: add module
Date: Mon, 23 Nov 2020 03:37:32 +0000
Message-ID: <103393.c731910076@nixpkgs.nixlore.dev>
In-Reply-To: <103393@nixpkgs.nixlore.dev>
References: <103393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103393#issuecomment-731910076
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johanot thanks for the validation, great idea!

@aanderse thanks for the stateDirectory!

Now I don't have any more failures on start. I still have a problem with the file sink though.
With the [file sink](https://vector.dev/docs/reference/sinks/file/#path) you need to define a path to send the logs to a file. The idea is to keep a copy for backup for example.
I got the following error
`Nov 23 02:50:30.096 ERROR vector::sinks::file: Unable to open the file. path=b\"day-23.log\" error=Permission denied (os error 13)`
I tried the following paths with the same outcome
`./logs/day-%d.log`, `day-%d.log`, `/root/day-%d.log`
having the path be `/var/lib/vector/day-%d.log` worked of course. Is that the cannonical behaviour (writing files there)?
If using that folder is what makes the most sense, then I think this is ready to merge.
