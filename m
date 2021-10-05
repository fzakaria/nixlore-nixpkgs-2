From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Lemmy module with database
Date: Tue, 05 Oct 2021 06:11:19 +0000
Message-ID: <139174.c934097740@nixpkgs.nixlore.dev>
In-Reply-To: <139174@nixpkgs.nixlore.dev>
References: <139174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139174#issuecomment-934097740
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last round of changes this time! https://github.com/happysalada/nixpkgs/commit/275d132901b21501693fab010b266d454f7e8c9a
(there will probably be something I've forgotten, but I can't think of anything).

- I struggled a bit with the secrets and permission, but actually using `LoadCredential` it worked like a charm (after a couple of gotchas, one of them being that credentials are not available in ExecPreStart). If this gets merged, it will be the first use of LoadCredential across nixpkgs! (it wasn't working until the recent systemd update)
- I added very bare docs
- I use the pattern you talked about @aanderse with `createLocally`. One thing I didn't really like is that the createLocally variable pollutes the resulting config file. Also I find that deducing that the database is local based on the environment variable is very brittle (you can't use a different socket path for example. In many examples I found, the socket path wasn't even taken into account). All in all I still think it's a good way to proceed.


Happy to take more feedback in case there is some.
