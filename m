From: "dpausp" <dpausp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] GitLab 13.0.14 -> 13.6.0
Date: Thu, 12 Nov 2020 20:47:04 +0000
Message-ID: <99116.c726333174@nixpkgs.nixlore.dev>
In-Reply-To: <99116@nixpkgs.nixlore.dev>
References: <99116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99116#issuecomment-726333174
X-GitHub-Login: dpausp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gitaly should start after Gitlab and Gitaly should be restarted when Gitlab restarts, so I changed the deps like this:

~~~
systemd.services.gitaly = {
  after = [ "network.target" "gitlab.service" ];
  requires = [ "gitlab.service" ];
  wantedBy = [ "multi-user.target" ];
~~~

and 

~~~
systemd.services.gitlab = {
  after = [ "gitlab-workhorse.service" "network.target" "gitlab-postgresql.service" "redis.service" ];
  requires = [ "gitlab-sidekiq.service" ];
  wantedBy = [ "multi-user.target" ];
~~~

With this, pushing still worked after multiple restarts of the gitlab service.

We are running the code from this PR with my changes on our staging Gitlab at the Flying Circus and prod is currently upgrading :)
