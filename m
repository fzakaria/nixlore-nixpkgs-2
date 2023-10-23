From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: granted wrapper script throws return error
Date: Mon, 23 Oct 2023 11:20:06 +0000
Message-ID: <258867.c1774975285@nixpkgs.nixlore.dev>
In-Reply-To: <258867@nixpkgs.nixlore.dev>
References: <258867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258867#issuecomment-1774975285
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still new in the nix ecosystem, but I think I figured this one out. My issue was that I saw the error mentioned above, but also couldn't get granted/assume to set environment variables in my shell and that my shell actually crashed when setting `alias assume="source assume"` as per granted documentation. I fixed it all with setting the alias to .assume-wrapped instead of just assume so `alias assume="source ${pkgs}/bin/.assume-wrapped"`. See this https://github.com/wcarlsen/nixos-config/blob/c5839a479074ad95cc68dcc0bf9a63dab55feb06/home/modules/aws.nix#L19

Yes, it's unexciting, I remember finding this variable `GRANTED_ALIAS_CONFIGURED` to disable checking for alias set somewhere in their issues. But other than that, it should now work as expected I guess.
