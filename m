From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion: can't be unpacked/built on macOS because of filenames
Date: Tue, 29 Dec 2020 01:13:54 +0000
Message-ID: <107768.c751912537@nixpkgs.nixlore.dev>
In-Reply-To: <107768@nixpkgs.nixlore.dev>
References: <107768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107768#issuecomment-751912537
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> generally, the "quick and dirty" way to fix this is to just delete all file paths which contain unicode, and then the hash should be able to be shared.
> 

I think the problem is that I haven't found an easy way to do that with the existing fetchfromGithub() call. Having the ability to delete things before it creates the hash would be interesting.

I guess ultimately, downloading the tarball and comparing the checksum of that also gets around the issue in a similar way. We still guarantee that the downloaded content is identical with what we expect and whether or not some test files collide during unpacking will not change the outcome of the build phase :)
