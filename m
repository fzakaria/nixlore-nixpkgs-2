From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: K3s service does not include ipset in path
Date: Mon, 06 Jun 2022 08:00:14 +0000
Message-ID: <176445.c1147160675@nixpkgs.nixlore.dev>
In-Reply-To: <176445@nixpkgs.nixlore.dev>
References: <176445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176445#issuecomment-1147160675
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report! I've put up a PR that should fix this over here: #176520

The fix you've got (adding it to the systemd path) is quite reasonable; I opted for adding it to the binary's path a layer down to make sure ipset is also available for someone running `sudo k3s server` or such by hand too.
