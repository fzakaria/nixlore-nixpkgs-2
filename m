From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab-runner service including "/cache" mount for docker executors even if overridden
Date: Tue, 15 Dec 2020 11:59:43 +0000
Message-ID: <106960.c745243699@nixpkgs.nixlore.dev>
In-Reply-To: <106960@nixpkgs.nixlore.dev>
References: <106960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106960#issuecomment-745243699
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a [gitlab-runner issue](https://gitlab.com/gitlab-org/gitlab-runner/-/merge_requests/807/diffs#3c41dc3a07c303b97a7ba6d515be249cc0cb5ad6_108_111), `dockerVolumes = [ "/cache:/cache" ];` should work.

Edit: yes, the issue is with the `:rw` part. Removing it fixes your issue.
