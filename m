From: "dpausp" <dpausp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] discourse: Fix plugin support
Date: Wed, 23 Jun 2021 23:14:13 +0000
Message-ID: <127931.c867218201@nixpkgs.nixlore.dev>
In-Reply-To: <127931@nixpkgs.nixlore.dev>
References: <127931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127931#issuecomment-867218201
X-GitHub-Login: dpausp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR builds with the following plugins:

- discourse-canned-replies
- discourse-solved
- discourse-chat-integration
- discourse-akismet
- discourse-rss-polling
- discourse-spoiler-alert

I can confirm that `discourse-solved` and `discourse-canned-replies` work as expected, haven't tested the others yet.

discourse-github breaks the build because it expects the `sawyer` and `octokit` gems which aren't included in Discourse. This plugin installs without the PR but I don't know if it actually works.

I don't have an idea yet how to package such plugins to make them easy to use. It's also hard to find out which plugin caused the problem because bundler just reports missing gems and you have to find the culprit by trial-and-error or by looking at their `plugin.rb`. 

discourse-yearly-review fails for a different reason, which also happens without the PR:

~~~
++++ bundle exec rake db:migrate
rake aborted!
LoadError: cannot load such file -- /build/source/plugins/discourse-yearly-review/app/jobs/yearly_review.rb
~~~
