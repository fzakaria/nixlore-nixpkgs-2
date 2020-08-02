From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapserver: update module to work with snapcast 0.20
Date: Sun, 02 Aug 2020 14:35:48 +0000
Message-ID: <94071.r459652461@nixpkgs.nixlore.dev>
In-Reply-To: <94071@nixpkgs.nixlore.dev>
References: <94071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94071#pullrequestreview-459652461
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> I also believe we need to add a static group for snapcast, since we need to allow other users like `mpd` to write to the pipe at `/run/snapserver/mpd`.

The server always creates the pipe with write access for all:
https://github.com/badaix/snapcast/blob/d44f3be4edee76494cecb1c28caf46969f3ba15c/server/streamreader/pipe_stream.cpp#L50

If we need access control for that it should be implemented upsteam.
