From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openconnect: fix paths to systemd tools in vpnc-script
Date: Sun, 09 May 2021 20:53:51 +0000
Message-ID: <121917.c835886889@nixpkgs.nixlore.dev>
In-Reply-To: <121917@nixpkgs.nixlore.dev>
References: <121917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121917#issuecomment-835886889
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien @liff This is https://github.com/abathur/resholve/issues/23. I'll be brief since I'm working on the fix at the moment, but the TL;DR:

- You (probably) aren't holding it wrong. I wasn't thinking about exec's FD behavior when I added it to a list of command-executing-commands that are all handled by the same code.
- The fix is tied up in a general refactor to separate out individual command handlers. I'm ~close, and have this issue fixed locally, but I'm very focused on the trees at the moment and don't have a great sense of how much longer it'll take to land. (I'm certainly hoping to make 21.05).
