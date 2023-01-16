From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/services/backup/syncoid: add per-command user option
Date: Mon, 16 Jan 2023 17:25:09 +0000
Message-ID: <208121.c1384361727@nixpkgs.nixlore.dev>
In-Reply-To: <208121@nixpkgs.nixlore.dev>
References: <208121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208121#issuecomment-1384361727
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

> I would like to ask/request for a test case for this usage

I would be willing and should be able to do that, I'm just not sure what to test here. Since this is about concurrent sends, it is inherently racy.

Doing a push from the `source` to the existing `target`, and "at the same time" also doing a second push, either just to a different pool/dataset or to a second target, would be easy to test, but I am not sure what the takeaway from that would be. With the patch (and different send users) it should always work. Without the test, it probably would have worked as well:
(I would expect that) ZFS only checks the permissions when starting a send (and maybe at each incremental snapshot in between?). So if both sends start "at the same time", before either finished, then the operation succeeds, even if they don't finish at the same time (and one of them thus removes the permissions for the other).

Building more complex test cases, maybe with syncoid-incremental sends should be possible, but I am not sure they would show reliable behavior.

Thoughts?
