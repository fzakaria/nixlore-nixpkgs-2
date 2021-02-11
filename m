From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS doesn't detect UID/GID collisions
Date: Thu, 11 Feb 2021 11:28:38 +0000
Message-ID: <112647.c777382323@nixpkgs.nixlore.dev>
In-Reply-To: <112647@nixpkgs.nixlore.dev>
References: <112647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112647#issuecomment-777382323
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So what would the expected behavior be, should update-user-groups emit a warning?

Yes, that would be helpful.
And more importantly UID/GID collisions in `users-groups.json` should IMO be a hard error during the evaluation (see https://github.com/NixOS/nixpkgs/issues/112647#issuecomment-776897039 - though we'd obviously have to detect the collision based on the sources for generating `users-groups.json` to throw an error during the evaluation; hopefully this won't cause much overhead).
