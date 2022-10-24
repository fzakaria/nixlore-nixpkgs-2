From: "isker" <isker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.47.5 -> 0.48.0
Date: Mon, 24 Oct 2022 03:09:16 +0000
Message-ID: <196304.c1288353362@nixpkgs.nixlore.dev>
In-Reply-To: <196304@nixpkgs.nixlore.dev>
References: <196304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196304#issuecomment-1288353362
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not happen when I run 48.0 in docker.

Just to clarify, I've been reproducing this by importing a local nixpkgs repo with your branch checked out and using an overlay, like this:
```
let
  local = import </path/to/squalus/branch> {};
in
{
# . . .
  nixpkgs.overlays =
    [ (self: super:
      {
        navidrome = local.navidrome;
      })
    ];
# . . .
}
```
If I should be doing it some other way, let me know.  I don't have a great understanding of nix.

You can try out the transcoding feature by logging in as an admin user and setting your web browser's player to use opus, so that you have an entry in the players config like this:
https://user-images.githubusercontent.com/5225653/197439710-9071ed2c-e0f5-4a74-ada8-7265300b9baa.png

When I do that, and go to play songs, the `/rest/stream` request (which normally downloads the entire audio file) often ends up "succeeding" with a `Content-Length` of 0, or failing with HTTP 416 (which is, I think, a weird equivalent of the former case, given that the requested `Range` is `0-`, i.e. all bytes).  The end result is that the web player UI hangs in the loading state, with a spinner in place of the play button.

I verified that my DB isn't the problem, by starting your branch's 48.0 with an empty data directory such that I get a new DB; transcoding still fails.

This happens with something like half of all the flacs that I try to play.  I could share some if needed over matrix.
