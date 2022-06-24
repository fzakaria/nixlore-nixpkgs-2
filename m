From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam-reattach: init at 1.3
Date: Fri, 24 Jun 2022 20:58:55 +0000
Message-ID: <178894.c1165933848@nixpkgs.nixlore.dev>
In-Reply-To: <178894@nixpkgs.nixlore.dev>
References: <178894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178894#issuecomment-1165933848
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still have to find out how to properly link or put the resulting pam_reattach.so in a location where it can be linked from to.
It needs to be referenced to inside /etc/pam.d/sudo like this:
`auth       optional       /path/to/lib/pam/pam_reattach.so ignore_ssh`
