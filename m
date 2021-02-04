From: "colinxs" <colinxs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoPatchelfHook fails with libmpi.dbg
Date: Thu, 04 Feb 2021 20:06:34 +0000
Message-ID: <91946.c773572068@nixpkgs.nixlore.dev>
In-Reply-To: <91946@nixpkgs.nixlore.dev>
References: <91946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91946#issuecomment-773572068
X-GitHub-Login: colinxs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the same issue with debug files while attempting to package `julia-bin`. Rather than checking if the file is executable (in my case they are), which would require manually chmod'ing, could we do something along of the lines of:
1) Allow specifying a list of files for autoPatchElf to ignore.
2) And/or rather than exiting on error, print a warning and continue.
