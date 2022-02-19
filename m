From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/remove-old-aliases.py: script to remove aliases older than $date
Date: Sat, 19 Feb 2022 22:32:33 +0000
Message-ID: <152162.c1046116642@nixpkgs.nixlore.dev>
In-Reply-To: <152162@nixpkgs.nixlore.dev>
References: <152162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152162#issuecomment-1046116642
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

now the script first converts old aliases to throws and adds a comment "Converted to throw $date"
```diff
- bridge_utils = bridge-utils; # Added 2015-02-20
+ bridge_utils = throw "'bridge_utils' has been renamed to/replaced by 'bridge-utils'"; # Converted to throw 2022-02-20
```

once a throw has a date older than the cutoff date , the throw line will be removed.

i still have to add some checks and clean the script a bit and then its ready
