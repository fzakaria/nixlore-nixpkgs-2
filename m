From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Syncthing relies on insecure version of go
Date: Sun, 21 Feb 2021 19:24:35 +0000
Message-ID: <113906.c782911193@nixpkgs.nixlore.dev>
In-Reply-To: <113906@nixpkgs.nixlore.dev>
References: <113906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113906#issuecomment-782911193
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMHO it was correct to update the go version as soon as it got unsupported. I would assume that security tests are not done against EOL versions as much as against supported versions.

Fair enough, but it should not be done if it breaks evaluation of packages on NixOS stable. The correct way to implement that change would've been to patch/update packages that depend on Go 1.14 _first_ and then remove / mark as insecure Go 1.14, so there is no intermittent breakage for stable users.
