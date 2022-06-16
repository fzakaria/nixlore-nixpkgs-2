From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Thu, 16 Jun 2022 19:12:33 +0000
Message-ID: <175919.c1158038283@nixpkgs.nixlore.dev>
In-Reply-To: <175919@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#issuecomment-1158038283
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @SuperSandro2000, Hi @aanderse,

Thanks, that's all really great and helpful feedback, I am learning a lot. I tried to address all of it, let me know if I am missing anything. Most notably the following to 3 things changed since your last reviews:

* I have added two dependencies, I had missed them before, as they are not in upstreams requirements.txt but only in their Dockerfile.
* I have simplified the manage script wrapper. It's now the users obligation to call sudo, the wrapper exits with an error if not. This avoids my former subshell hackery and seems easier to maintain long-term.
* I went through the options and used a freeform submodule as suggested, and think it's a much cleaner implementation now.
  A small improvement could maybe be made, I there was a way to the naming scheme in settings from ENV_VAR to nixVariable, maybe with the options apply? :eyes: 

I've also added some more tests which should cover at least core functionality. Running the apps pre-populated repl via "healthchecks-manage shell" works now as well, It did not find a "python" executable in $PATH before.

I did have a test for user creation and was intending to write a test for logins and basic e2e tests for, well, healthcheck notifications, but CSRF tokens made it hard to do that with curl. And a full-blown selenium-based test could be a good project for another PR.  

Pending ofborg results, I think this could finally be mergable? What du you think?

(I've left the branch dirty for the moment, because I am not sure if you can easily review just the most recent changes if I squash and force-push. Will rebase on master & squash before eventual merge).

Thanks for your time and commitment, @SuperSandro2000 & @aanderse! :100: :tada:
