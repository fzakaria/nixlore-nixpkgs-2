From: "pecigonzalo" <pecigonzalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: restore ability to easily view the container output in the logs
Date: Fri, 26 Aug 2022 14:57:57 +0000
Message-ID: <102769.c1228601471@nixpkgs.nixlore.dev>
In-Reply-To: <102769@nixpkgs.nixlore.dev>
References: <102769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102769#issuecomment-1228601471
X-GitHub-Login: pecigonzalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

👋🏼 I was just looking at why my NixOS system had double logs for my containers. I traced it back to this change, as we now print both as container (due to `log-driver=journald`) and as the service (due to the changes made in this PR).

I agree with the nice to have of being able to do `journalctl -u <servicename>` but logging to journald twice is not so good. I would propose that we we change the default logging driver then and keep this.

If you agree, I can create a PR with the change.
Thanks!
