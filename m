From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: fix `/etc/resolv.conf` reference in FHS env
Date: Wed, 10 Nov 2021 11:59:51 +0000
Message-ID: <145258.c965062943@nixpkgs.nixlore.dev>
In-Reply-To: <145258@nixpkgs.nixlore.dev>
References: <145258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145258#issuecomment-965062943
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This means the content of the file is no longer life updated, right?

Well, the default behavior hasn't changed :) 
You can override `/etc/resolv.conf` within the FHS env if you'd like to, that's it (and if you're not using `systemd-resolved`, you shouldn't have any issues in the first place).

However, if needed you can specify an alternative location. What that is, is up to you :) I'm using a store-path with a hard-coded nameserver since that's good enough, but one could also point `/etc/resolv.conf` to an arbitrary location in the filesystem.
