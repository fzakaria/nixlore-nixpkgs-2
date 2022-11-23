From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Path library design
Date: Wed, 23 Nov 2022 19:31:09 +0000
Message-ID: <200718.c1325564988@nixpkgs.nixlore.dev>
In-Reply-To: <200718@nixpkgs.nixlore.dev>
References: <200718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200718#issuecomment-1325564988
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just for clarity, aside from "strings are slower", what is the advantage of the `path` construct?
> 
> I intentionally avoid them, preferring strings, because of the footguns but seeing all of the effort y'all are dedicating to using paths I'm wondering if there's something I'm out of the loop on.

They're self-contained, they automatically normalize, and lazy trees are also paths, you can use them directly in builtins such as `pathExists`. In my experience, the footguns can be avoided:
 - don't use them in string interpolation, unless you want to copy the path
 - don't do `path + "/" + something`, but `path + "/${something}"` or `path + ("/" + something)`

Relative path strings on the other hand are not self-contained, because they are only valid in relation to some other thing, making you require two parameters instead of one, or adding some sort of implicit context to the code. They can get messy with extra `/`s.

Probably forgetting something that I've said before in this thread.
