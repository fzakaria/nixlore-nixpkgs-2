From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Services keep running after main process exit
Date: Tue, 13 Jun 2023 17:46:10 +0000
Message-ID: <237591.c1589765597@nixpkgs.nixlore.dev>
In-Reply-To: <237591@nixpkgs.nixlore.dev>
References: <237591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237591#issuecomment-1589765597
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is working as documented.  Things with `ExitType=main` are supposed to be a good citizen to their forked processes.  If you are forking off processes without waiting for them you're supposed to use `ExitType=cgroup`. So even though it's a change in behaviour it is consistent with the documentation.
