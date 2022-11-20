From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] puddletag: fix permissions so our wrapper works
Date: Sun, 20 Nov 2022 12:21:47 +0000
Message-ID: <201599.c1321118800@nixpkgs.nixlore.dev>
In-Reply-To: <201599@nixpkgs.nixlore.dev>
References: <201599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201599#issuecomment-1321118800
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do we not use the wrapper script anymore when changing the permission manually?

The wrapper script was being called, but it didn’t do anything since the permissions on the script were 0444. Changing that to 0555 makes it do its thing.
