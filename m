From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtx: init at 1.30.5
Date: Thu, 09 Mar 2023 08:53:13 +0000
Message-ID: <218450.c1461591775@nixpkgs.nixlore.dev>
In-Reply-To: <218450@nixpkgs.nixlore.dev>
References: <218450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218450#issuecomment-1461591775
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok I believe I've solved everything except tests.
I'll be honest, I don't fully understand why they're failing and it changes from version to version.
On 1.18 it looked like a network issue, at least at first sight. The test suite would start but many tests would fail.
Now (1.22) it looks like the init function for tests sets up some fake home directory? Something like that. Fails with `~/data/plugins/tiny/bin/list-aliases no such file or directory` but the tests don't even start this time at all.
