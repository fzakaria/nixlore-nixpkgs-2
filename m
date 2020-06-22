From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 85: zeromq-3.2.5: 1 advisory
Date: Mon, 22 Jun 2020 10:40:41 +0000
Message-ID: <91032.c647435954@nixpkgs.nixlore.dev>
In-Reply-To: <91032@nixpkgs.nixlore.dev>
References: <91032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91032#issuecomment-647435954
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to this comment https://github.com/zeromq/zeromq4-x/commit/b6e3e0f601e2c1ec1f3aac880ed6a3fe63043e51#commitcomment-11520547, `zeromq3` should not be affected. Nontheless, this is a very old version and there are only two packages depends on it: 
 - rzmq (apparently supports 4.x but is broken since 2016)
 - jzmq (support 3.x and looks unmaintained)

jzmq is only needed by apache stom but the dependecy as since been dropped: see https://issues.apache.org/jira/browse/STORM-1?jql=text%20~%20%22jzmq%22.

@edwtjo @vizanto can you update apache storm so we can get rid of jzmq?
