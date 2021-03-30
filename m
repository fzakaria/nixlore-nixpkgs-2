From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccache: 4.2 -> 4.2.1
Date: Tue, 30 Mar 2021 23:27:51 +0000
Message-ID: <118032.r624780799@nixpkgs.nixlore.dev>
In-Reply-To: <118032@nixpkgs.nixlore.dev>
References: <118032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118032#pullrequestreview-624780799
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@r-burns @r-ryantm I just tried building both 4.2 & 4.2.1 on my Big Sur 11.1 VM, and I'm getting the same failures for both builds:
```
The following tests FAILED:
           3 - test.basedir (Failed)
          17 - test.multi_arch (Failed)
```

Both tests failed because `compgen` could not be found. Although, it looks like the Hydra job for `ccache` is ok: https://hydra.nixos.org/build/139872512. It looks like there's some kind of environment difference between our Mac machines and the Hydra builder.

I think it would be okay to submit this as-is since it looks like we won't have this problem on Hydra.

This problem seems similar to https://github.com/NixOS/nixpkgs/issues/62268.

Reviewed-by: kira-bruneau <kira-bruneau@users.noreply.github.com>
