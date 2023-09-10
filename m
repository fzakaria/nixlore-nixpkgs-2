From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Sun, 10 Sep 2023 12:32:25 +0000
Message-ID: <241973.r1618774173@nixpkgs.nixlore.dev>
In-Reply-To: <241973@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#pullrequestreview-1618774173
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've successfully deployed this to my homeserver without any adjustments and it's working fine. There are a few rough edges though that I'd like to see cleaned up before merging. All in all thank you @999eagle and also @dali99 for your work on this (AFAIS both PRs seem to have a few inspirations from each other already).

Let me explain why I decided to go with this PR:
* I think the refactoring of the log config stuff to allow workers to configure logging on their own is quite nice
* There are rather helpful assertions in here which catch some easy-to-make mistakes.
* The entire generation of units for workers somehow works around the module-system in a very weird way that I really don't want to maintain.
