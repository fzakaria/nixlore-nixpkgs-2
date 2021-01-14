From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kwallet pam fix
Date: Thu, 14 Jan 2021 23:24:20 +0000
Message-ID: <103080.c760541415@nixpkgs.nixlore.dev>
In-Reply-To: <103080@nixpkgs.nixlore.dev>
References: <103080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103080#issuecomment-760541415
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SCOTT-HAMILTON This PR currently can't be merged as the current version of pam master is higher than the one in this PR. Could you remove that change from the PR? :)

As for the sed command itself, I would not feel comfortable doing such a direct `sed` on the pam file, as it can very easily become a security liability, if an update to the configuration file starts relying on the fact that it is include and not substack. Could you instead copy the whole file, and maybe assert that upstream is the old file before using the new file instead? (or, alternatively, a patch that has as context the whole file would probably fit the bill too)
