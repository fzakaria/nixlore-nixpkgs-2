From: "ztzg" <ztzg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zookeeper: 3.4.12 -> 3.6.2 & assorted changes
Date: Wed, 02 Dec 2020 10:36:55 +0000
Message-ID: <104889.c737144513@nixpkgs.nixlore.dev>
In-Reply-To: <104889@nixpkgs.nixlore.dev>
References: <104889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104889#issuecomment-737144513
X-GitHub-Login: ztzg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @stigtsp,

Thank you for the review.

> I'm (also) getting test failures on `darwin x68` for `perl530Packages.NetZooKeeper`, however `perl532Packages.NetZooKeeper` builds/tests OK
[…]
> Also, ofBorg builds [fail](https://github.com/NixOS/nixpkgs/pull/104889/checks?check_run_id=1459692689) on a test on `linux x68` and `linux aarch64`:

Yeah.  The remaining issues are a priori not `macOS` related, but just tests being flaky.

Given that the test suite is run in an environment where no ZooKeeper server is available, most tests are in fact being skipped.  The ZooKeeper library being highly asynchronous, I suspect some of the remaining paths suffer from races.  (The failing `t/35_log.t` above, for example, seems to be grepping the log before the connecting thread has had a chance to observe the TCP connection failure.)

I am consequently considering completely disabling the test suite.

> Upstream for [perlPackages.NetZooKeeper](https://github.com/mark-5/p5-net-zookeeper) has some recent patches in master for zookeeper 3.6, this might be an option.

Indeed.  I now realize that the situation with the CPAN Perl binding is not ideal, having diverged from ZooKeeper upstream.  I have [added a note and asked about upcoming releases](https://github.com/mark-5/p5-net-zookeeper/issues/12#issue-755126050); perhaps Mark has some suggestions.

In the meantime, I have pushed a new iteration with fetches the current tip of his `master` branch, and while it makes integration easier, I don't have high hopes wrt. tests—as I just saw it (sporadically) fail `t/35_log.t` on my workstation.

Cheers, -D
