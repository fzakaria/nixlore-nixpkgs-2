From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: streamLayeredImage fail with tar creation error in GitHub Action
Date: Sun, 12 Nov 2023 13:34:02 +0000
Message-ID: <251995.c1807130582@nixpkgs.nixlore.dev>
In-Reply-To: <251995@nixpkgs.nixlore.dev>
References: <251995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251995#issuecomment-1807130582
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jceb The PR linked above was closed because it meant that the implementation was more restrictive than it was before. However, I have no idea how to make the docker tools both mount the `proc` directory and also support creating a tarball of the whole faked root without getting permission denied errors.

Thus, I'm not sure what the path forward is. I could see a couple of potential ways to go but I don't really know how to pull off either one of them:
1. Revert to using fakechroot and make all tests pass with that program
2. Update how a docker layer tar is created
3. Update what is included in the proot in a more granular way to allow most uses of a mounted /proc but not getting permission denied errors.

I'd be happy to look at any solution someone comes up with. I just don't think I'll be able to solve this issue myself.
