From: "JayRovacsek" <JayRovacsek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dockutil 2.0.5 -> 3.0.2
Date: Thu, 07 Apr 2022 00:05:32 +0000
Message-ID: <167488.c1090942884@nixpkgs.nixlore.dev>
In-Reply-To: <167488@nixpkgs.nixlore.dev>
References: <167488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167488#issuecomment-1090942884
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe you want to replace this with something like this? This structure have already been merged with tools like mysides and is also used within other darwin-specific packages:

Thanks a ton for the speedy feedback @tboerger! The recommended changes work grand, however (and maybe it's my lack of understanding on how the universal Mach-O binarties work or maybe it's not related to this at all) if the resulting output exists in only `$out/bin` an exit code of 137 is given on execution, compared to `$out/usr/local/bin` and then symlinked to the `$out/bin` location where an exit code of 0 occurs.

I've dug into logs via the Console application and can't see any obvious tail to chase on the error plus redirecting stderr to   either a file or stdout gives no clues on why a 137 error code is given :disappointed: 

Keen to hear if you have a recommendation on how we could resolve this - I've otherwise applied all other recommended changes as per: https://github.com/NixOS/nixpkgs/pull/167488/commits/b0a396b9bf5166304e730d35540fe41b7b833951
