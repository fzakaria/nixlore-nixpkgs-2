From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul-template: 0.19.4 -> 0.25.1
Date: Sun, 03 Jan 2021 19:46:07 +0000
Message-ID: <108329.c753667051@nixpkgs.nixlore.dev>
In-Reply-To: <108329@nixpkgs.nixlore.dev>
References: <108329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108329#issuecomment-753667051
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like there are other reasons that tests will not work:

1. A consul server must be running for `main_test.go` to run
2. Somehow that causes an invocation of `/sbin/sysctl` looking for the ephemeral port range
3. This executable does not exist in the nix sandbox
