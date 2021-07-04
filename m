From: "neonfuz" <neonfuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .xprofile is being sourced twice
Date: Sun, 04 Jul 2021 02:06:16 +0000
Message-ID: <119513.c873500378@nixpkgs.nixlore.dev>
In-Reply-To: <119513@nixpkgs.nixlore.dev>
References: <119513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119513#issuecomment-873500378
X-GitHub-Login: neonfuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the line above resulted in the xprofile not being sourced at all. Adding some test logging code to the xsessionWrapper I discovered the entire wrapper is being called twice, not just the xprofile. So the bug is in what calls xsessionWrapper not in the wrapper itself.
