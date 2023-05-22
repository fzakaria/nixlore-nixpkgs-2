From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme: (Initial) Generation of multiple certs can be triggered concurrently, causing high system load
Date: Mon, 22 May 2023 15:37:54 +0000
Message-ID: <232505.c1557442899@nixpkgs.nixlore.dev>
In-Reply-To: <232505@nixpkgs.nixlore.dev>
References: <232505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232505#issuecomment-1557442899
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One further comment on my lock-based idea: I had only intended to start with the mutually-excluding `flock` as a first try. Having a semaphore lock solution, allowing for a limited number of concurrent runs, is a far better approach and potential improvement. I just need to find a good semaphore solution that does not leave stale locks around after process crash. `flock` appears to unlock automatically once a process crashes and thus the file descriptors used for locking are released.
