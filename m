From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can Systemd 247 "credentials" logic solve secret management for us?
Date: Fri, 18 Jun 2021 04:05:28 +0000
Message-ID: <102397.c863738873@nixpkgs.nixlore.dev>
In-Reply-To: <102397@nixpkgs.nixlore.dev>
References: <102397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102397#issuecomment-863738873
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just an additional note that I tried to run this on the systemd 247.6 without DynamicUser. ExecStartPre and LoadCredentials seem to be enough to trigger the bug (for me).
I just wanted to test passing several LoadCredentials to a service.
It seems that the credentials don't show when you run `systemctl show my-service` perhaps it's just because of the bug. I thought I might just share this.
Just as an aside, I submitted a PR upstream to test this on plausible analytics. The PR has been merged, but they haven't released a new version. the systemd PR update on nixpkgs is not merged either, so no rush I think, just sharing my plan.
