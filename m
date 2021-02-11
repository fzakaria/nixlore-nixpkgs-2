From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prosody: fix broken tests
Date: Thu, 11 Feb 2021 19:00:39 +0000
Message-ID: <112801.r588888697@nixpkgs.nixlore.dev>
In-Reply-To: <112801@nixpkgs.nixlore.dev>
References: <112801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112801#pullrequestreview-588888697
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the heads up!

We want the muc join operation to be blocking. If it's not, we won't wait for the MUC test to be run. Looking at https://github.com/poezio/slixmpp/commit/c7d87a27e18aa15d317fb8b8c262f0567f3d1253 , it seems like we now want to use the `join_muc_wait` function instead of the `join_muc` + `wait=true`.

The `CthonTest` class is run asynchronously. I did not find a way to exit with the appropriate exitcode, hence the grep. By removing that grep call, the test will never fail. To the point: I assume you removed it from here because `join_muc` was not executed hence  "XMPP SCRIPT TEST SUCCESSS" never printed. This failure is however legit :)
