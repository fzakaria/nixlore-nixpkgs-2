From: "jali-clarke" <jali-clarke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: add `Type = "oneshot"` to generated backup service(s)
Date: Thu, 19 May 2022 13:17:14 +0000
Message-ID: <173410.c1131676978@nixpkgs.nixlore.dev>
In-Reply-To: <173410@nixpkgs.nixlore.dev>
References: <173410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173410#issuecomment-1131676978
X-GitHub-Login: jali-clarke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose that makes sense.  Maybe this is an XY-problem on my end.  I'd like to write a service that fires one hour after the borgbackup job, but if the borgbackup job is running, my service should wait for it to finish before actually starting.  If my understanding is correct, this can be done by having the borgbackup job be a `oneshot` service.

Instead, I can have my service start up, poll the borgbackup job's status, and continue on once the job has exited.  But setting the borgbackup job to be a `oneshot` is simpler.  I'll close this PR since the behaviour you described makes more sense and we can just override the service type in our module config.
