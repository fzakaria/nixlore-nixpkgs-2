From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs-provided Fish shell breaks Fish's support for software distribution
Date: Thu, 08 Sep 2022 23:41:42 +0000
Message-ID: <190229.c1241340940@nixpkgs.nixlore.dev>
In-Reply-To: <190229@nixpkgs.nixlore.dev>
References: <190229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190229#issuecomment-1241340940
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this may be a totally... bad idea, but something I came up with is dynamically setting the sysconf dir based on what exists. What this would look like in practice is a wrapper that goes through a list of potential sysconf dirs (sorted by priority), and when one exists, setting the environment variable to that (and caching using a separate environment variable) -- or just setting it if it's unset.

This isn't currently possible since Fish would override the sysconf directory on startup, but with a one line patch we can disable this.

Thoughts welcome, I'd be happy to implement this if we agree to move forward with it :)
