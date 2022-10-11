From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrapProgram: preserve the original program filename
Date: Tue, 11 Oct 2022 07:25:47 +0000
Message-ID: <192086.c1274209872@nixpkgs.nixlore.dev>
In-Reply-To: <192086@nixpkgs.nixlore.dev>
References: <192086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192086#issuecomment-1274209872
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like both ideas to move the binaries to a subfolder or to change the loader/interpreter, I guess both methods have pro and cons even if I tend to like the modified interpreter as it seems cleaner to me. 

For reference on the method proposed by @infinisil I made a while ago a simple proof of concept for scripts https://github.com/NixOS/nixpkgs/issues/60260#issuecomment-810944154 Note that for "well known" script languages (bash, python…) we could also directly modify the source of the script, this way the path is configured even if we manually call `python myfile`/`bash myfile` instead of `./myfile`. (Note that right now it would give you an error if you try `python myfile` as the wrapper is a bash program…). I'm wondering if we want to do it for both the script and the interpreter in case the interpreter also needs to have its path configured.

And for static executable we can just use the old method I guess as I think they take the name of the old file.

Note that one of the advantage of this approach compared to having a separate wrapped binary is that if the program tries to save `$0` to restart itself later, it will still be able to do so while loading the path variables.
