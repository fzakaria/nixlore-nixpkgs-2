From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: add config option for multiple configurations
Date: Wed, 18 Aug 2021 10:47:46 +0000
Message-ID: <134384.c901012882@nixpkgs.nixlore.dev>
In-Reply-To: <134384@nixpkgs.nixlore.dev>
References: <134384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134384#issuecomment-901012882
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the sketch, I have a couple of questions.
- The naming of virtualHosts, proxyPass, and locations is intended to make things consistent with the other reverse proxies, correct ? I'm just wondering for somebody knowing caddy how much of a learning curve it will represent ? (I feel a bit that it inherits some of the cruft of other reverse proxies. But again consistency might be better to help other people try it)
- One question that I have regarding this, is that there are some global snippets that need to be defined. Is there the same concept for httpd and nginx ? In my case those snippets are in the caddy.configFile. Perhaps those should just be part of the general caddy.configFile definition ?
- One other question is that inside a matcher there is an order for the rules to be matched. Here the extraConfig would need to put first, however in other cases it might need to appear last. I'm not sure about that should work in practice.

For these reasons, do you think it makes sense to have an intermediate step where people can just use multiple configs to be merged, then in a separate PR, try to break down into virtualHosts and try to gather feedback from other users ? (I don't know if the change to break appart the virtualHosts attribute by attribute makes sense, but I feel, stuff like serverAlias, definitely make sense and should be uncontroversial. Stuff around how to put the extraConfig, before or after, might take more discussion).
I'm thinking the discussion process for how to break it down would benefit discussion and so might take longer. So merging an intermediate PR to try to deliver some of the benefits directly might be a win (At the moment, unless I misunderstood, someone enabling caddy in  wordpress https://github.com/NixOS/nixpkgs/pull/132663, would not be able to expose anything else).
