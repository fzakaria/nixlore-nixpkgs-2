From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.backendStdenv: mismatch with stdenv causes libstdc++ errors
Date: Sun, 09 Apr 2023 20:48:52 +0000
Message-ID: <220341.c1501210485@nixpkgs.nixlore.dev>
In-Reply-To: <220341@nixpkgs.nixlore.dev>
References: <220341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220341#issuecomment-1501210485
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuela it would appear that our jedi tricks [aren't sufficient to force bazel into using the correct libstdc++ version](https://mastodon.acm.org/system/media_attachments/files/110/114/743/897/692/513/original/2d72397b47a9e8a2.jpg), and I'm pretty sure this isn't unrelated to us using `cudatoolkit.cc`

I have a suspicion that we're observing an instance of https://github.com/NixOS/nixpkgs/issues/225493, which is why I filed it right now. In fact, I'm pretty certain: if all `wrapCCWith` does is it adds `propagatedBuildInputs`, then there's no way bazel would take heed of that.

Maybe we could verify this by... adding `stdenv.cc.cc.lib` to the `symlinkJoin` (choosing the correct stdenv right in the expression, ad hoc, just for the test)
