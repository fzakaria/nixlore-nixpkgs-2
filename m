From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitea: 1.19.4 -> 1.20.0
Date: Mon, 17 Jul 2023 16:15:24 +0000
Message-ID: <243883.c1638456821@nixpkgs.nixlore.dev>
In-Reply-To: <243883@nixpkgs.nixlore.dev>
References: <243883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243883#issuecomment-1638456821
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> or should we use https://blog.gitea.com/release-of-1.20.0/#-systemd-notify-support-21151 ?

Sounds like a good idea! @techknowlogick would you mind adding that to this PR?

> Do we need https://github.com/NixOS/nixpkgs/pull/241497/files#diff-8fc27249c6db4db29555807acb61dd85c6118492c05b1696ff92183dd4266277R18 ?

Not sure, my personal instance is now running with 1.20 and I haven't spotted any issues so far.
However, @bendlas sorry, I'm not sure if I fully understand the problem you had in #241497. Is it possible to provide a minimal reproducer?

In fact, I had to do a similar fix, though: For some reason, `AppDataPath` (that's used for `CHUNKED_UPLOAD_PATH`) pointed to the store-path even though it should've been overridden by the module. While manually declaring CHUNKED_UPLOAD_PATH solved the issue for me, I'm not sure if that's actually a bug somewhere. @techknowlogick since you seem to also work on the upstream code-base, would you mind taking a closer look? :)
